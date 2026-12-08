#!/usr/bin/env python
"""Apply an amplitude cut to every qnm220_* / qnmd220_* run in a directory.

Run from (or point --run-dir at) a directory holding run directories named
qnm220_{lmn}-{w}wavelet or qnmd220_{lmn}-{w}wavelet, each containing a raw
PE output INFERENCE.hdf. For each run directory this:

1. finds the ringdown__amp* parameters in INFERENCE.hdf, leaving out
   ringdown__amp221 and ringdown__amp220_snr (see --exclude),
2. builds the cut '(ringdown__ampA <= 0.6) & (ringdown__ampB <= 0.6) & ...',
3. writes posterior.hdf (no cut) and posterior_cut.hdf (with the cut) next
   to INFERENCE.hdf with pycbc_inference_extract_samples,
4. runs recalc_evidences.py on them, which overwrites the evidence in
   posterior_cut.hdf with the evidence of the restricted prior,
5. deletes posterior.hdf, leaving INFERENCE.hdf and posterior_cut.hdf.

A run with no amplitudes left to cut (e.g. qnm220_221-*) gets a
posterior_cut.hdf with no constraint, so its evidence is unchanged.

Runs whose posterior_cut.hdf has already been corrected are skipped, so the
script can be re-run after a failure or when new runs finish. Use
--overwrite to redo them. A failure in one run is reported and the others
continue; the exit status is 1 if any run failed.

Usage:
    python cut_all_evidences.py [--run-dir DIR] [--max-amp 0.6] [--dry-run]
"""

import argparse
import glob
import os
import shlex
import subprocess
import sys

import h5py

HERE = os.path.dirname(os.path.abspath(__file__))

parser = argparse.ArgumentParser(
    description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
parser.add_argument("--run-dir", default=".",
                    help="Directory holding the qnm220_*/qnmd220_* run "
                         "directories. Default: the current directory.")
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
parser.add_argument("--overwrite", action="store_true",
                    help="Redo runs that already have a corrected "
                         "posterior_cut.hdf.")
parser.add_argument("--dry-run", action="store_true",
                    help="Print what would be done without doing it.")
opts = parser.parse_args()


def run_dirs():
    patterns = ["qnm220_*-*", "qnmd220_*-*"]
    if opts.include_220_only:
        patterns += ["qnm220-*", "qnmd220-*"]
    found = set()
    for pat in patterns:
        found.update(glob.glob(os.path.join(opts.run_dir, pat)))
    return sorted(d for d in found if os.path.isdir(d))


def amp_params(path):
    """The ringdown__amp* parameters sampled in a raw inference file."""
    with h5py.File(path, "r") as f:
        names = list(f["samples"].keys())
    return sorted(p for p in names
                  if p.startswith("ringdown__amp") and p not in opts.exclude)


def already_done(path):
    if not os.path.isfile(path):
        return False
    try:
        with h5py.File(path, "r") as f:
            return "evidence_cut_constraint" in f.attrs
    except OSError:
        return False


def run(cmd, cwd):
    print("    $ " + shlex.join(cmd))
    if not opts.dry_run:
        subprocess.run(cmd, cwd=cwd, check=True)


def remove(path):
    if os.path.exists(path):
        print(f"    removing {os.path.basename(path)}")
        if not opts.dry_run:
            os.remove(path)


def process(d):
    raw = os.path.join(d, opts.input_name)
    uncut = os.path.join(d, opts.uncut_name)
    cut = os.path.join(d, opts.cut_name)
    if not os.path.isfile(raw):
        return "skipped", f"no {opts.input_name}"
    if already_done(cut) and not opts.overwrite:
        return "skipped", f"{opts.cut_name} already corrected"

    amps = amp_params(raw)
    constraint = " & ".join(f"({p} <= {opts.max_amp:g})" for p in amps)
    print(f"    cut: {constraint if constraint else 'none'}")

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
        if opts.overwrite:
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
        sys.exit(f"no qnm220_*/qnmd220_* directories in {opts.run_dir}")

    results = []
    for d in dirs:
        print(f"==> {d}")
        try:
            status, note = process(d)
        except Exception as err:  # e.g. an unreadable INFERENCE.hdf
            status, note = "failed", f"{type(err).__name__}: {err}"
        print(f"    {status}: {note}")
        results.append((d, status, note))

    print("\nSummary")
    for d, status, note in results:
        print(f"  {status:<8} {os.path.basename(d):<32} {note}")
    if any(status == "failed" for _, status, _ in results):
        sys.exit(1)


if __name__ == "__main__":
    main()

