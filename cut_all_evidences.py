#!/usr/bin/env python
"""Apply an amplitude cut to every qnm220_* / qnmd220_* run in a directory.

Run from (or point --run-dir at) a directory holding run directories named
qnm220_{lmn}-{w}wavelet or qnmd220_{lmn}-{w}wavelet, each containing a raw
PE output INFERENCE.hdf. For each run directory this:

1. finds the sampled ringdown__amp{lmn} parameters in INFERENCE.hdf, leaving
   out ringdown__amp220 and ringdown__amp221 (see --exclude); the SNR
   parameter ringdown__amp220_snr is never cut,
2. builds the cut on these (intrinsic) amplitudes,
   '(ringdown__ampA <= 0.6) & (ringdown__ampB <= 0.6) & ...',
3. writes posterior.hdf (no cut) and posterior_cut.hdf (with the cut) next
   to INFERENCE.hdf with pycbc_inference_extract_samples,
4. runs recalc_evidences.py on them, which overwrites the evidence in
   posterior_cut.hdf with the evidence of the restricted prior (the prior
   fraction inside the cut is estimated from draws of the amplitude priors),
5. deletes posterior.hdf, leaving INFERENCE.hdf and posterior_cut.hdf.

INFERENCE.hdf is only read, never changed. Datasets added to it by earlier
versions of this script (the spheroidal harmonics s{lmn} and the extrinsic
amplitudes ringdown__amp{lmn}_ext) are left where they are and play no part
in the cut or the evidence.

A run with no amplitudes left to cut (e.g. qnm220_221-*) gets a
posterior_cut.hdf with no constraint, so its evidence is unchanged.

Every posterior_cut.hdf this script writes is marked with the attribute
evidence_cut_version. Runs whose posterior_cut.hdf has this script's mark and
the same cut are skipped, so the script can be re-run after a failure or when
new runs finish. Any other posterior_cut.hdf, such as one made by an earlier
version of this script (e.g. with the cut on the extrinsic amplitudes), is
replaced. Use --overwrite to redo every run. A failure in one run is reported
and the others continue; the exit status is 1 if any run failed.

With --jobs N, N run directories are processed at once, each in its own
thread running its own pycbc commands. The output of each directory is
collected and printed in one block when that directory finishes, so the
blocks of different directories do not interleave.

Usage:
    python cut_all_evidences.py [--run-dir DIR [DIR ...]] [--max-amp 0.6]
                                [--jobs N] [--dry-run]
"""

import argparse
import concurrent.futures
import glob
import os
import re
import shlex
import subprocess
import sys
import threading

import h5py

HERE = os.path.dirname(os.path.abspath(__file__))

# Marks the posterior_cut.hdf files made by this version of the script; files
# without it (or with another value) are remade.
CUT_VERSION = "intrinsic-amplitude-cut-1"
AMP_RE = re.compile(r"^ringdown__amp(\d)(\d)(\d)$")

parser = argparse.ArgumentParser(
    description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
parser.add_argument("--run-dir", nargs="+", default=["."],
                    help="Directory (or directories) holding the "
                         "qnm220_*/qnmd220_* run directories. With several, "
                         "all of their runs share the --jobs workers. "
                         "Default: the current directory.")
parser.add_argument("--max-amp", type=float, default=0.6,
                    help="Upper limit applied to each amplitude. "
                         "Default 0.6.")
parser.add_argument("--exclude", nargs="+",
                    default=["ringdown__amp220", "ringdown__amp221"],
                    help="ringdown__amp{lmn} parameters not to cut. Default: "
                         "ringdown__amp220 ringdown__amp221.")
parser.add_argument("--include-220-only", action="store_true",
                    help="Also process the qnm220-*/qnmd220-* runs (220 only, "
                         "no amplitude to cut), so every run has a "
                         "posterior_cut.hdf.")
parser.add_argument("--input-name", default="INFERENCE.hdf")
parser.add_argument("--uncut-name", default="posterior.hdf")
parser.add_argument("--cut-name", default="posterior_cut.hdf")
parser.add_argument("--recalc-script",
                    default=os.path.join(HERE, "recalc_evidences.py"),
                    help="Path to recalc_evidences.py. Default: next to "
                         "this script.")
parser.add_argument("--recalc-args", default="",
                    help="Extra arguments passed to recalc_evidences.py, "
                         "as one quoted string, e.g. "
                         "'--n-prior-draws 1000000'.")
parser.add_argument("--overwrite", action="store_true",
                    help="Redo every run, even those whose posterior_cut.hdf "
                         "is already up to date.")
parser.add_argument("--jobs", type=int, default=1,
                    help="Number of run directories to process in parallel. "
                         "Each uses about one core. 0 means one per core. "
                         "Default 1.")
parser.add_argument("--dry-run", action="store_true",
                    help="Print what would be done without doing it.")
opts = parser.parse_args()
if opts.jobs < 0:
    parser.error("--jobs must be >= 0")
if opts.jobs == 0:
    opts.jobs = os.cpu_count() or 1
# commands run inside each run directory, so a relative path given here must
# be made absolute
opts.recalc_script = os.path.abspath(opts.recalc_script)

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
    patterns = ["qnm220_*-*", "qnmd220_*-*"]
    if opts.include_220_only:
        patterns += ["qnm220-*", "qnmd220-*"]
    found = set()
    for top in opts.run_dir:
        for pat in patterns:
            found.update(glob.glob(os.path.join(top, pat)))
    return sorted(d for d in found if os.path.isdir(d))


def amp_params(path):
    """The ringdown__amp{lmn} parameters to cut in a raw inference file.

    Only the sampled amplitudes themselves match: not ringdown__amp220_snr,
    nor derived datasets such as ringdown__amp330_ext."""
    with h5py.File(path, "r") as f:
        names = list(f["samples"].keys())
    return sorted(p for p in names
                  if AMP_RE.match(p) and p not in opts.exclude)


def up_to_date(path, constraint):
    """Whether ``path`` was made by this version with this constraint."""
    if not os.path.isfile(path):
        return False
    try:
        with h5py.File(path, "r") as f:
            done = f.attrs.get("evidence_cut_constraint")
            version = f.attrs.get("evidence_cut_version")
    except OSError:
        return False
    if isinstance(done, bytes):
        done = done.decode()
    if isinstance(version, bytes):
        version = version.decode()
    return version == CUT_VERSION and done == (constraint or "none")


def mark(path, extra=None):
    """Mark ``path`` as made by this version of the script."""
    if opts.dry_run:
        return
    with h5py.File(path, "a") as f:
        f.attrs["evidence_cut_version"] = CUT_VERSION
        for key, val in (extra or {}).items():
            f.attrs[key] = val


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
    if os.path.exists(path):
        say(f"    removing {os.path.basename(path)}")
        if not opts.dry_run:
            os.remove(path)


def process(d):
    raw = os.path.join(d, opts.input_name)
    uncut = os.path.join(d, opts.uncut_name)
    cut = os.path.join(d, opts.cut_name)
    if not os.path.isfile(raw):
        return "skipped", f"no {opts.input_name}"
    amps = amp_params(raw)
    constraint = " & ".join(f"({p} <= {opts.max_amp:g})" for p in amps)
    if up_to_date(cut, constraint) and not opts.overwrite:
        return "skipped", f"{opts.cut_name} already up to date"
    if os.path.exists(cut):
        say(f"    replacing the existing {opts.cut_name}")
    say(f"    cut: {constraint if constraint else 'none'}")

    # --force: replace any posterior.hdf / posterior_cut.hdf already there
    extract = ["pycbc_inference_extract_samples", "--force",
               "--input-file", opts.input_name]
    try:
        if not amps:
            # nothing to cut: the restricted posterior is the full one
            run(extract + ["--output-file", opts.cut_name], d)
            mark(cut, {"evidence_cut_constraint": "none",
                       "evidence_cut_posterior_fraction": 1.,
                       "evidence_cut_prior_fraction": 1.})
            return "done", "no amplitudes to cut; evidence unchanged"
        run(extract + ["--output-file", opts.uncut_name], d)
        run(extract + ["--output-file", opts.cut_name,
                       "--constraint", constraint], d)
        recalc = [sys.executable, opts.recalc_script,
                  "--unconstrained-file", opts.uncut_name,
                  "--constrained-file", opts.cut_name,
                  "--constraint", constraint]
        recalc += opts.recalc_args.split()
        run(recalc, d)
        mark(cut)
    except subprocess.CalledProcessError as err:
        # leave only INFERENCE.hdf behind so the run is redone next time
        remove(uncut)
        remove(cut)
        return "failed", f"'{err.cmd[0]}' exited with {err.returncode}"
    finally:
        remove(uncut)
    return "done", constraint


def main():
    if not os.path.isfile(opts.recalc_script):
        sys.exit(f"recalc script not found: {opts.recalc_script}")
    dirs = run_dirs()
    if not dirs:
        sys.exit("no qnm220_*/qnmd220_* directories in "
                 + " ".join(opts.run_dir))

    def handle(d, collect):
        _log.lines = [] if collect else None
        say(f"==> {d}")
        try:
            status, note = process(d)
        except Exception as err:  # e.g. an unreadable INFERENCE.hdf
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
