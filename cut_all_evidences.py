#!/usr/bin/env python
"""Apply an amplitude cut to every qnm220_* / qnmd220_* run in a directory.

Run from (or point --run-dir at) a directory holding run directories named
qnm220_{lmn}-{w}wavelet or qnmd220_{lmn}-{w}wavelet, each containing a raw
PE output INFERENCE.hdf. For each run directory this:

0. adds to the samples of INFERENCE.hdf, using
   pycbc_inference_model_stats --skip-model:
   - the spheroidal harmonics s{lmn} (real part) of the 220 mode and of
     every mode with a ringdown__amp{lmn} parameter (e.g. s220, s330, s210,
     s221), and
   - the extrinsic amplitude of every such mode,
         ringdown__amp{lmn}_ext = ringdown__amp{lmn} |S_lmn| / |S_220|,
     with S the complex spheroidal harmonic at the sampled inclination and
     final spin.
   They are written to a temporary copy, which replaces INFERENCE.hdf only
   after checking that every dataset, group and attribute of the original is
   still there with the same shape; nothing is removed. Runs that already
   have all of them are left alone (see --no-harmonics),
1. finds the ringdown__amp{lmn} parameters in INFERENCE.hdf, leaving out
   ringdown__amp221 (see --exclude),
2. builds the cut on their extrinsic amplitudes,
   '(ringdown__ampA_ext <= 0.6) & (ringdown__ampB_ext <= 0.6) & ...',
3. writes posterior.hdf (no cut) and posterior_cut.hdf (with the cut) next
   to INFERENCE.hdf with pycbc_inference_extract_samples,
4. runs recalc_evidences.py on them, which overwrites the evidence in
   posterior_cut.hdf with the evidence of the restricted prior. The prior
   fraction inside the cut is estimated from prior draws of the amplitudes,
   inclination and final spin, on which the extrinsic amplitudes are
   computed with the same expressions,
5. deletes posterior.hdf, leaving INFERENCE.hdf and posterior_cut.hdf.

A run with no amplitudes left to cut (e.g. qnm220_221-*) gets a
posterior_cut.hdf with no constraint, so its evidence is unchanged.

Runs whose posterior_cut.hdf has already been corrected with the same cut
are skipped (one corrected with a different cut, e.g. the earlier cut on the
intrinsic amplitudes, is remade), so the
script can be re-run after a failure or when new runs finish. Use
--overwrite to redo them. If harmonics are added to a run that was already
cut, its posterior_cut.hdf is remade so that it has them too. A failure in
one run is reported and the others continue; the exit status is 1 if any run
failed.

With --jobs N, N run directories are processed at once, each in its own
thread running its own pycbc commands. The output of each directory is
collected and printed in one block when that directory finishes, so the
blocks of different directories do not interleave.

Usage:
    python cut_all_evidences.py [--run-dir DIR [DIR ...]] [--max-amp 0.6]
                                [--jobs N]
                                [--dry-run]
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
                    default=["ringdown__amp221", "ringdown__amp220_snr"],
                    help="ringdown__amp* parameters not to cut. Default: "
                         "ringdown__amp221 ringdown__amp220_snr.")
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
parser.add_argument("--no-harmonics", action="store_true",
                    help="Do not add the spheroidal harmonics to "
                         "INFERENCE.hdf.")
parser.add_argument("--model-stats-exe", default="pycbc_inference_model_stats",
                    help="pycbc_inference_model_stats to use; it must "
                         "support --skip-model (the skip-model-stats "
                         "branch). Default: the one on the PATH.")
parser.add_argument("--overwrite", action="store_true",
                    help="Redo runs that already have a corrected "
                         "posterior_cut.hdf.")
parser.add_argument("--jobs", type=int, default=1,
                    help="Number of run directories to process in parallel. "
                         "Each uses about one core (mostly for the "
                         "harmonics). 0 means one per core. Default 1.")
parser.add_argument("--dry-run", action="store_true",
                    help="Print what would be done without doing it.")
opts = parser.parse_args()
if opts.jobs < 0:
    parser.error("--jobs must be >= 0")
if opts.jobs == 0:
    opts.jobs = os.cpu_count() or 1
# commands run inside each run directory, so relative paths given here must
# be made absolute (a bare command name is still looked up on the PATH)
opts.recalc_script = os.path.abspath(opts.recalc_script)
if os.sep in opts.model_stats_exe:
    opts.model_stats_exe = os.path.abspath(opts.model_stats_exe)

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
    """The ringdown__amp{lmn} parameters to cut in a raw inference file."""
    with h5py.File(path, "r") as f:
        names = list(f["samples"].keys())
    return sorted(p for p in names
                  if AMP_RE.match(p) and p not in opts.exclude)


def harm(ell, m, n):
    """Expression for the complex +m spheroidal harmonic of mode lmn."""
    return (f'spher_harms("spheroidal", {ell}, {m}, {n}, {HARM_ARGS[0]}, 0., '
            f'{HARM_ARGS[1]})[0]')


def ext_name(amp):
    return amp + "_ext"


def ext_expr(amp):
    """Expression for the extrinsic amplitude of ringdown__amp{lmn}."""
    ell, m, n = (int(i) for i in AMP_RE.match(amp).groups())
    return (f"{amp} * absolute({harm(ell, m, n)}) / "
            f"absolute({harm(2, 2, 0)})")


AMP_RE = re.compile(r"^ringdown__amp(\d)(\d)(\d)$")
HARM_ARGS = ("ringdown__inclination", "ringdown__final_spin")


def harmonic_params(path):
    """The model_stats --parameters for the harmonics and extrinsic
    amplitudes missing from a file.

    A harmonic for 220 and for every mode lmn with a ringdown__amp{lmn}
    parameter, and an extrinsic amplitude for every such parameter.
    Returns (all names, missing --parameters arguments)."""
    with h5py.File(path, "r") as f:
        names = set(f["samples"].keys())
    missing = [p for p in HARM_ARGS if p not in names]
    if missing:
        raise ValueError(f"cannot compute harmonics: {', '.join(missing)} "
                         "not in the samples")
    amps = sorted(p for p in names if AMP_RE.match(p))
    modes = {(2, 2, 0)} | {tuple(int(i) for i in AMP_RE.match(p).groups())
                           for p in amps}
    want, args = [], []
    for ell, m, n in sorted(modes):
        name = f"s{ell}{m}{n}"
        want.append(name)
        if name not in names:
            args.append(f"{harm(ell, m, n)}.real:{name}")
    for amp in amps:
        name = ext_name(amp)
        want.append(name)
        if name not in names:
            args.append(f"{ext_expr(amp)}:{name}")
    return want, args


def layout(path):
    """Every group/dataset in a file -> (shape or None, attribute names)."""
    out = {}
    with h5py.File(path, "r") as f:
        out["/"] = (None, set(f.attrs))

        def visit(name, obj):
            shape = obj.shape if isinstance(obj, h5py.Dataset) else None
            out[name] = (shape, set(obj.attrs))
        f.visititems(visit)
    return out


def check_superset(orig, new, added):
    """Raise if ``new`` lost or changed anything of ``orig``, or lacks
    the ``added`` samples."""
    before, after = layout(orig), layout(new)
    for name, (shape, attrs) in before.items():
        if name not in after:
            raise RuntimeError(f"{name} missing from the new file")
        if after[name][0] != shape:
            raise RuntimeError(f"{name} changed shape: {shape} -> "
                               f"{after[name][0]}")
        if not attrs <= after[name][1]:
            raise RuntimeError(f"{name} lost attributes "
                               f"{sorted(attrs - after[name][1])}")
    nsamp = before["samples/loglikelihood"][0] \
        if "samples/loglikelihood" in before else None
    for p in added:
        key = f"samples/{p}"
        if key not in after:
            raise RuntimeError(f"{key} was not written")
        if nsamp is not None and after[key][0] != nsamp:
            raise RuntimeError(f"{key} has shape {after[key][0]}, "
                               f"expected {nsamp}")


def add_harmonics(d, raw):
    """Add the missing harmonics to INFERENCE.hdf. Returns the names added."""
    want, args = harmonic_params(raw)
    if not args:
        say(f"    harmonics: {', '.join(want)} already present")
        return []
    added = [a.rsplit(":", 1)[1] for a in args]
    say(f"    harmonics: adding {', '.join(added)}")
    tmp = os.path.splitext(raw)[0] + ".harmonics_tmp.hdf"
    try:
        run([opts.model_stats_exe, "--input-file", opts.input_name,
             "--output-file", os.path.basename(tmp), "--skip-model",
             "--force", "--verbose", "--parameters"] + args, d)
        if not opts.dry_run:
            check_superset(raw, tmp, added)
            os.replace(tmp, raw)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    return added


def already_done(path, constraint):
    """Whether ``path`` was already corrected with this constraint."""
    if not os.path.isfile(path):
        return False
    try:
        with h5py.File(path, "r") as f:
            done = f.attrs.get("evidence_cut_constraint")
    except OSError:
        return False
    if isinstance(done, bytes):
        done = done.decode()
    return done == (constraint or "none")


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
    added = []
    if not opts.no_harmonics:
        try:
            added = add_harmonics(d, raw)
        except subprocess.CalledProcessError as err:
            return "failed", (f"adding harmonics: '{err.cmd[0]}' exited with "
                              f"{err.returncode}; {opts.input_name} unchanged")
    amps = amp_params(raw)
    constraint = " & ".join(f"({ext_name(p)} <= {opts.max_amp:g})"
                            for p in amps)
    redo = opts.overwrite or bool(added)
    if already_done(cut, constraint) and not redo:
        return "skipped", f"{opts.cut_name} already corrected"
    say(f"    cut: {constraint if constraint else 'none'}")

    extract = ["pycbc_inference_extract_samples", "--force",
               "--input-file", opts.input_name]
    try:
        if not amps:
            # nothing to cut: the restricted posterior is the full one
            run(extract + ["--output-file", opts.cut_name], d)
            if not opts.dry_run:
                with h5py.File(cut, "a") as f:
                    f.attrs["evidence_cut_constraint"] = "none"
                    f.attrs["evidence_cut_posterior_fraction"] = 1.
                    f.attrs["evidence_cut_prior_fraction"] = 1.
            return "done", "no amplitudes to cut; evidence unchanged"
        run(extract + ["--output-file", opts.uncut_name], d)
        run(extract + ["--output-file", opts.cut_name,
                       "--constraint", constraint], d)
        recalc = [sys.executable, opts.recalc_script,
                  "--unconstrained-file", opts.uncut_name,
                  "--constrained-file", opts.cut_name,
                  "--constraint", constraint]
        for p in amps:
            recalc += ["--define", f"{ext_name(p)}={ext_expr(p)}"]
        if redo:
            recalc.append("--force")
        recalc += opts.recalc_args.split()
        run(recalc, d)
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

