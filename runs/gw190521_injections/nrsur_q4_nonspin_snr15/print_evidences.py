#!/usr/bin/env python
"""Compare the log evidence of the qnm220* and qnmd220* ringdown runs.

Loops over every qnm220* and qnmd220* directory next to this script, reads
the log evidence (and its error) from the .hdf file in each one, and prints:

* the 220-only evidence from qnm220-1wavelet and qnmd220-1wavelet, and
* for every other directory, its evidence minus the matching 220-only
  evidence: qnmd220* directories are compared with qnmd220-1wavelet,
  qnm220* directories with qnm220-1wavelet.

The difference is the natural-log Bayes factor of that run against the
220-only run. Its error is the two evidence errors added in quadrature.

Directories without an .hdf file are skipped. If a directory has more than
one .hdf file, the raw PE output INFERENCE.hdf is read; use --input-name to
choose another file, or --cut to read only the posterior_cut.hdf files
written by cut_all_evidences.py (whose evidences have been corrected for
the amplitude cut). Directories without the chosen file are skipped.

Usage: ./print_evidences.py [--cut | --input-name NAME]
  e.g. ./print_evidences.py > evidences.txt
       ./print_evidences.py --cut > evidences_cut.txt
"""

import argparse
import glob
import math
import os
import sys

from pycbc.inference.io import loadfile

INPUT_NAME = ""  # set from the command line; empty = auto-detect
RAW_NAME = "INFERENCE.hdf"  # preferred when a directory has several files
CUT_NAME = "posterior_cut.hdf"
BASELINES = {"qnm220": "qnm220-1wavelet", "qnmd220": "qnmd220-1wavelet"}


def find_input(dirname):
    """Return the .hdf file to read in ``dirname``, or None to skip it."""
    files = sorted(glob.glob(os.path.join(dirname, "*.hdf")))
    if not files:
        print(f"Skipping {dirname}: no .hdf file")
        return None
    if INPUT_NAME:
        path = os.path.join(dirname, INPUT_NAME)
        if not os.path.isfile(path):
            print(f"Skipping {dirname}: {INPUT_NAME} not found")
            return None
        return path
    if len(files) > 1:
        raw = os.path.join(dirname, RAW_NAME)
        if os.path.isfile(raw):
            return raw
        print(f"Skipping {dirname}: several .hdf files, use --input-name: "
              + ", ".join(os.path.basename(f) for f in files))
        return None
    return files[0]


def read_evidence(path):
    """Return (log evidence, error) from an inference file, or None."""
    try:
        with loadfile(path, "r") as fp:
            lnz, dlnz = fp.log_evidence
    except KeyError:
        print(f"Skipping {path}: no log_evidence stored in the file")
        return None
    return float(lnz), float(dlnz)


def family(dirname):
    """qnmd220 or qnm220, depending on how the directory name starts."""
    return "qnmd220" if dirname.startswith("qnmd220") else "qnm220"


def parse_args():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--cut", action="store_true",
                       help=f"read only the {CUT_NAME} files")
    group.add_argument("--input-name", default="",
                       help="read this file in every directory")
    return parser.parse_args()


def main():
    global INPUT_NAME
    opts = parse_args()
    INPUT_NAME = CUT_NAME if opts.cut else opts.input_name

    # Work from the directory containing this script.
    os.chdir(os.path.dirname(os.path.abspath(__file__)))

    dirs = sorted(d for d in glob.glob("qnm220*") + glob.glob("qnmd220*")
                  if os.path.isdir(d))
    if not dirs:
        sys.exit("No qnm220* or qnmd220* directories found")

    if INPUT_NAME:
        print(f"Log evidence from the {INPUT_NAME} files")
    evidence = {}
    for d in dirs:
        path = find_input(d)
        if path is None:
            continue
        result = read_evidence(path)
        if result is not None:
            evidence[d] = result

    print()
    print("220-only log evidence")
    for fam in ("qnm220", "qnmd220"):
        base = BASELINES[fam]
        if base in evidence:
            lnz, dlnz = evidence[base]
            print(f"  {base:<30} ln Z = {lnz:.3f} +/- {dlnz:.3f}")
        else:
            print(f"  {base:<30} not available")

    print()
    print("Log evidence relative to the matching 220-only run")
    print(f"  {'directory':<30} {'ln Z':>22}   {'ln Z - ln Z_220':>22}"
          "   compared with")
    for d in dirs:
        if d in BASELINES.values() or d not in evidence:
            continue
        lnz, dlnz = evidence[d]
        base = BASELINES[family(d)]
        line = f"  {d:<30} {lnz:>12.3f} +/- {dlnz:<6.3f}"
        if base in evidence:
            base_lnz, base_dlnz = evidence[base]
            diff = lnz - base_lnz
            err = math.hypot(dlnz, base_dlnz)
            line += f"   {diff:>12.3f} +/- {err:<6.3f}   {base}"
        else:
            line += f"   {'n/a':>22}   {base} not available"
        print(line)


if __name__ == "__main__":
    main()

