#!/usr/bin/env python
"""Extract all posteriors in a run directory.

Run from (or point --run-dir at) a directory holding run directories named
qnm220[_{lmn}]-{w}wavelet or qnmd220[_{lmn}]-{w}wavelet, each containing a
raw PE output INFERENCE.hdf. For each run directory this runs
pycbc_inference_extract_samples on INFERENCE.hdf and writes posterior.hdf
next to it.

INFERENCE.hdf is only read, never changed.

posterior.hdf is first written as posterior.partial.hdf and renamed only
once pycbc_inference_extract_samples has finished, so a posterior.hdf that
exists is always complete, even if the job was killed (e.g. by a Slurm time
limit) part-way through. A leftover *.partial.hdf is removed and redone the
next time. With --skip-existing, run directories that already have a
posterior.hdf are skipped, so a resubmitted job picks up where the last one
stopped.

With --jobs N, N run directories are processed at once, each in its own
thread running its own pycbc commands. The output of each directory is
collected and printed in one block when that directory finishes, so the
blocks of different directories do not interleave. --jobs 0 uses one per
CPU this process may run on (under Slurm, the CPUs allocated to the job).

Usage:
    python extract_posteriors.py [--run-dir DIR [DIR ...]]
                                 [--jobs N] [--skip-existing] [--dry-run]
"""

import argparse
import concurrent.futures
import glob
import os
import shlex
import subprocess
import sys
import threading

parser = argparse.ArgumentParser(
    description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
parser.add_argument("--run-dir", nargs="+", default=["."],
                    help="Directory (or directories) holding the "
                         "qnm220*/qnmd220* run directories. With several, "
                         "all of their runs share the --jobs workers. "
                         "Default: the current directory.")
parser.add_argument("--input-name", default="INFERENCE.hdf")
parser.add_argument("--output-name", default="posterior.hdf")
parser.add_argument("--jobs", type=int, default=1,
                    help="Number of run directories to process in parallel. "
                         "Each uses about one core. 0 means one per "
                         "available CPU. Default 1.")
parser.add_argument("--skip-existing", action="store_true",
                    help="Skip run directories that already have the "
                         "output file. Without it, the output is redone.")
parser.add_argument("--dry-run", action="store_true",
                    help="Print what would be done without doing it.")
opts = parser.parse_args()
if opts.jobs < 0:
    parser.error("--jobs must be >= 0")
if opts.jobs == 0:
    # os.cpu_count() is every CPU on the node; under Slurm (or any CPU
    # affinity limit) only the allocated ones may be used
    try:
        opts.jobs = len(os.sched_getaffinity(0))
    except AttributeError:  # not available on macOS
        opts.jobs = os.cpu_count() or 1
if not opts.output_name.endswith(".hdf"):
    parser.error("--output-name must end in .hdf")
# temporary name for the output while it is being written
PARTIAL_NAME = opts.output_name[:-len(".hdf")] + ".partial.hdf"

# With --jobs > 1 each thread collects its directory's output in _log.lines
# and main() prints it when the directory is done.
_log = threading.local()
_print_lock = threading.Lock()


def say(msg):
    lines = getattr(_log, "lines", None)
    if lines is None:
        print(msg, flush=True)
    else:
        lines.append(msg)


def run_dirs():
    # qnm220* does not match qnmd220*, so both prefixes are listed
    patterns = ["qnm220*-*wavelet", "qnmd220*-*wavelet"]
    found = set()
    for top in opts.run_dir:
        for pat in patterns:
            found.update(glob.glob(os.path.join(top, pat)))
    return sorted(d for d in found if os.path.isdir(d))


def run(cmd, cwd):
    say("    $ " + shlex.join(cmd))
    if opts.dry_run:
        return
    if getattr(_log, "lines", None) is None:
        subprocess.run(cmd, cwd=cwd, check=True)
        return
    # parallel: capture the output so it can be printed with its directory
    proc = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True)
    _log.lines.extend(proc.stdout.rstrip("\n").splitlines())
    if proc.returncode:
        raise subprocess.CalledProcessError(proc.returncode, cmd)


def remove(path):
    """Delete path if it exists (not in a dry run)."""
    if os.path.exists(path):
        say(f"    removing {os.path.basename(path)}")
        if not opts.dry_run:
            os.remove(path)


def process(d):
    """Extract one run directory. Returns (status, note)."""
    raw = os.path.join(d, opts.input_name)
    out = os.path.join(d, opts.output_name)
    partial = os.path.join(d, PARTIAL_NAME)
    if not os.path.isfile(raw):
        return "skipped", f"no {opts.input_name}"
    if opts.skip_existing and os.path.isfile(out):
        return "skipped", f"{opts.output_name} already exists"

    # left over from an earlier run that was killed part-way
    remove(partial)
    # --force: overwrite the partial file if it somehow exists
    cmd = ["pycbc_inference_extract_samples", "--force",
           "--input-file", opts.input_name, "--output-file", PARTIAL_NAME]
    try:
        run(cmd, d)
    except subprocess.CalledProcessError as err:
        remove(partial)
        return "failed", f"'{err.cmd[0]}' exited with {err.returncode}"
    if opts.dry_run:
        return "dry-run", f"would write {opts.output_name}"
    # atomic on the same filesystem: posterior.hdf is never half-written
    os.replace(partial, out)
    return "done", f"wrote {opts.output_name}"


def main():
    dirs = run_dirs()
    if not dirs:
        sys.exit("no qnm220*/qnmd220* directories in "
                 + " ".join(opts.run_dir))

    def handle(d, collect):
        _log.lines = [] if collect else None
        say(f"==> {d}")
        try:
            status, note = process(d)
        except Exception as err:  # e.g. an unreadable directory
            status, note = "failed", f"{type(err).__name__}: {err}"
        say(f"    {status}: {note}")
        return d, status, note, _log.lines

    results = []
    if opts.jobs == 1:
        for d in dirs:
            results.append(handle(d, collect=False)[:3])
    else:
        njobs = min(opts.jobs, len(dirs))
        print(f"Processing {len(dirs)} run directories, {njobs} at a time",
              flush=True)
        with concurrent.futures.ThreadPoolExecutor(njobs) as pool:
            futures = [pool.submit(handle, d, True) for d in dirs]
            try:
                for i, fut in enumerate(
                        concurrent.futures.as_completed(futures), 1):
                    d, status, note, lines = fut.result()
                    with _print_lock:
                        print(f"\n[{i}/{len(dirs)}] " + lines[0][4:])
                        print("\n".join(lines[1:]), flush=True)
                    results.append((d, status, note))
            except KeyboardInterrupt:
                # don't start any more directories; the running commands
                # get the interrupt from the terminal too
                for fut in futures:
                    fut.cancel()
                raise
        results.sort()

    # name runs by their path below the common parent of all run dirs, so
    # runs of different injections with the same name can be told apart
    base = os.path.commonpath([os.path.abspath(d) for d in dirs])
    if len(dirs) == 1:
        base = os.path.dirname(base)
    names = [os.path.relpath(os.path.abspath(d), base) for d, _, _ in results]
    width = max(len(n) for n in names)
    print("\nSummary")
    for name, (_, status, note) in zip(names, results):
        print(f"  {status:<8} {name:<{width}}  {note}")
    if any(status == "failed" for _, status, _ in results):
        sys.exit(1)


if __name__ == "__main__":
    main()

