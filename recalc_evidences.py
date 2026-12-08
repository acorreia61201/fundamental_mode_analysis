#!/usr/bin/env python
"""Recompute the log evidence after applying a cut to a PyCBC posterior.

Cutting the posterior to a region R is equivalent to re-running with the
prior restricted to R (and renormalized). The evidence of that restricted
run is

    ln Z_R = ln Z + ln f_post - ln f_prior

where Z is the evidence of the original run, f_post is the fraction of
posterior samples inside R, and f_prior is the fraction of prior mass
inside R.

Typical use:

    pycbc_inference_extract_samples --input-file run.hdf \\
        --output-file posterior.hdf
    pycbc_inference_extract_samples --input-file run.hdf \\
        --output-file posterior_cut.hdf \\
        --constraint 'ringdown__amp330 <= 0.6'
    python recompute_cut_evidence.py \\
        --unconstrained-file posterior.hdf \\
        --constrained-file posterior_cut.hdf \\
        --constraint 'ringdown__amp330 <= 0.6'

Parameters in the cut that are not sampled directly, such as the extrinsic
amplitude ringdown__amp330_ext = ringdown__amp330 |S_330| / |S_220|, are
given with --define NAME=EXPR. They are computed on the prior draws (and on
the posterior samples, if those don't already hold them), so f_prior is the
prior mass of the cut in terms of the sampled parameters. For example:

    --constraint 'ringdown__amp330_ext <= 0.6' \
    --define 'ringdown__amp330_ext=ringdown__amp330 * absolute(spher_harms(
        "spheroidal", 3, 3, 0, ringdown__inclination, 0.,
        ringdown__final_spin)[0]) / absolute(spher_harms("spheroidal", 2, 2,
        0, ringdown__inclination, 0., ringdown__final_spin)[0])'

The constrained file's ``log_evidence`` / ``dlog_evidence`` attributes are
overwritten with the corrected values. The original values are kept in
``unconstrained_log_evidence`` / ``unconstrained_dlog_evidence``, and the
cut is recorded in ``evidence_cut_constraint``, so the script refuses to
correct the same file twice unless --force is given.
"""

import argparse
import logging

import h5py
import numpy

from pycbc import init_logging
from pycbc.distributions import (
    JointDistribution,
    read_constraints_from_config,
    read_distributions_from_config,
    read_params_from_config,
)
from pycbc.inference.io import loadfile
from pycbc.io.record import get_vars_from_arg
from pycbc.transforms import apply_transforms, read_transforms_from_config

parser = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawTextHelpFormatter)
parser.add_argument("--unconstrained-file", required=True,
                    help="Posterior file WITHOUT the cut (e.g. from "
                         "pycbc_inference_extract_samples with no "
                         "--constraint). Must hold log_evidence and the "
                         "run's config file.")
parser.add_argument("--constrained-file", required=True,
                    help="Posterior file WITH the cut applied. Its evidence "
                         "attributes are overwritten.")
parser.add_argument("--constraint", required=True,
                    help="The cut, written exactly as passed to "
                         "pycbc_inference_extract_samples, e.g. "
                         "'ringdown__amp330 <= 0.6'.")
parser.add_argument("--define", action="append", default=[],
                    metavar="NAME=EXPR",
                    help="Define a derived parameter used in --constraint as "
                         "a function of the sampled parameters. It is "
                         "computed on the prior draws, and on the posterior "
                         "samples if they don't hold NAME. Can be given "
                         "several times.")
parser.add_argument("--n-prior-draws", type=int, default=int(1e5),
                    help="Number of prior draws used to estimate f_prior. "
                         "Default 1e5.")
parser.add_argument("--prior-fraction", type=float, default=None,
                    help="Use this exact prior fraction instead of estimating "
                         "it by Monte Carlo (e.g. 0.6/a_max for a uniform "
                         "prior on [0, a_max] with no constraints).")
parser.add_argument("--seed", type=int, default=0,
                    help="Random seed for the prior draws. Default 0.")
parser.add_argument("--dry-run", action="store_true",
                    help="Print the result but do not modify any file.")
parser.add_argument("--force", action="store_true",
                    help="Overwrite even if the constrained file has already "
                         "been corrected by this script.")
parser.add_argument("--verbose", action="count", default=1)
opts = parser.parse_args()
init_logging(opts.verbose)


def as_str(val):
    return val.decode() if isinstance(val, bytes) else str(val)


defines = []
for arg in opts.define:
    name, sep, expr = arg.partition("=")
    if not sep or not name.strip() or not expr.strip():
        parser.error(f"--define must be NAME=EXPR, got {arg!r}")
    defines.append((name.strip(), expr.strip()))
defined_names = {name for name, _ in defines}


def add_defined(arr):
    """Add the --define parameters that ``arr`` doesn't already have."""
    for name, expr in defines:
        if name not in arr.fieldnames:
            logging.info("Computing %s for %d samples", name, arr.size)
            vals = numpy.asarray(arr[expr], dtype=float)
            arr = arr.add_fields(vals, names=name)
    return arr


# --------------------------------------------------------------------------
# Original evidence, posterior fraction, and config
# --------------------------------------------------------------------------
with loadfile(opts.unconstrained_file, "r") as fp:
    try:
        logz, dlogz = fp.log_evidence
    except KeyError as err:
        raise ValueError(f"{opts.unconstrained_file} has no log_evidence "
                         "attribute") from err
    if "evidence_cut_constraint" in fp.attrs:
        raise ValueError(f"{opts.unconstrained_file} has already had a cut "
                         "applied to its evidence; pass the uncut file")
    samples = fp.read_samples(list(fp[fp.samples_group].keys()))
    cp = fp.read_config_file()

samples = add_defined(samples)
n_all = samples.size
inside = numpy.asarray(samples[opts.constraint], dtype=bool)
n_in = int(inside.sum())
if n_in == 0:
    raise ValueError("no posterior samples satisfy the constraint")

with loadfile(opts.constrained_file, "r") as fp:
    n_cut = fp[fp.samples_group][next(iter(fp[fp.samples_group].keys()))].size
    done_keys = ("evidence_cut_constraint", "unconstrained_log_evidence")
    prior_attrs = {k: fp.attrs[k] for k in done_keys if k in fp.attrs}

if n_cut != n_in:
    raise ValueError(
        f"the constrained file has {n_cut} samples, but applying "
        f"'{opts.constraint}' to the unconstrained file keeps {n_in} of "
        f"{n_all}. Make sure both files come from the same run with the same "
        "extraction options, and that --constraint matches.")

f_post = n_in / n_all
# binomial error; assumes the posterior samples are independent
df_post = numpy.sqrt(f_post * (1. - f_post) / n_all)

# --------------------------------------------------------------------------
# Prior fraction
# --------------------------------------------------------------------------
if opts.prior_fraction is not None:
    f_prior = opts.prior_fraction
    df_prior = 0.
    logging.info("Using the given prior fraction %f", f_prior)
else:
    variable_params, static_params = read_params_from_config(cp)
    wf_transforms = None
    if any(cp.get_subsections("waveform_transforms")):
        wf_transforms = read_transforms_from_config(cp, "waveform_transforms")
    dists = read_distributions_from_config(cp)
    cons = read_constraints_from_config(cp, transforms=wf_transforms,
                                        static_args=static_params)
    # If the cut only involves variable parameters whose priors are not
    # touched by any [constraint-*] section, the prior factorizes and only
    # those priors need to be drawn from. This avoids drawing every
    # parameter and evaluating unrelated constraints.
    cut_vars = get_vars_from_arg(opts.constraint) - defined_names
    for _, expr in defines:
        cut_vars |= get_vars_from_arg(expr)
    cut_vars &= set(variable_params)
    sub = [d for d in dists if not cut_vars.isdisjoint(d.params)]
    sub_params = [p for d in sub for p in d.params]
    con_vars = set()
    for con in cons:
        con_vars |= get_vars_from_arg(con.constraint_arg)
    if cut_vars and con_vars.isdisjoint(sub_params):
        logging.info("Drawing only from the priors of %s",
                     ", ".join(sub_params))
        prior = JointDistribution(sub_params, *sub)
    else:
        logging.info("Drawing from the full prior")
        prior = JointDistribution(variable_params, *dists, constraints=cons)
    logging.info("Drawing %d samples from the prior", opts.n_prior_draws)
    numpy.random.seed(opts.seed)
    draws = prior.rvs(size=opts.n_prior_draws)
    try:
        prior_inside = add_defined(draws)[opts.constraint]
    except (NameError, AttributeError, ValueError, KeyError):
        # the cut needs a parameter that is not a variable parameter; derive
        # it with the waveform transforms
        if wf_transforms is None:
            raise
        draws = apply_transforms(draws, wf_transforms)
        prior_inside = add_defined(draws)[opts.constraint]
    prior_inside = numpy.asarray(prior_inside, dtype=bool)
    f_prior = prior_inside.mean()
    df_prior = numpy.sqrt(f_prior * (1. - f_prior) / opts.n_prior_draws)
    if f_prior == 0:
        raise ValueError("no prior draws satisfy the constraint")
    if f_prior == 1:
        logging.warning("All prior draws satisfy the constraint; the cut "
                        "does not restrict the prior")

# --------------------------------------------------------------------------
# Corrected evidence
# --------------------------------------------------------------------------
logz_new = logz + numpy.log(f_post) - numpy.log(f_prior)
dlogz_new = numpy.sqrt(dlogz**2 + (df_post / f_post)**2
                       + (df_prior / f_prior)**2)

print(f"constraint        : {opts.constraint}")
for name, expr in defines:
    print(f"  {name} = {expr}")
print(f"posterior samples : {n_in} / {n_all} inside")
print(f"f_post            : {f_post:.6f} +/- {df_post:.6f}")
print(f"f_prior           : {f_prior:.6f} +/- {df_prior:.6f}")
print(f"original  ln Z    : {logz:.4f} +/- {dlogz:.4f}")
print(f"corrected ln Z    : {logz_new:.4f} +/- {dlogz_new:.4f}")

if opts.dry_run:
    print("dry run; no file modified")
    raise SystemExit(0)

if prior_attrs and not opts.force:
    raise ValueError(
        f"{opts.constrained_file} was already corrected (constraint "
        f"'{as_str(prior_attrs.get('evidence_cut_constraint'))}'); use "
        "--force to overwrite")

with h5py.File(opts.constrained_file, "a") as f:
    f.attrs["unconstrained_log_evidence"] = logz
    f.attrs["unconstrained_dlog_evidence"] = dlogz
    f.attrs["log_evidence"] = logz_new
    f.attrs["dlog_evidence"] = dlogz_new
    f.attrs["evidence_cut_constraint"] = opts.constraint
    if defines:
        f.attrs["evidence_cut_definitions"] = [f"{n}={e}" for n, e in defines]
    f.attrs["evidence_cut_posterior_fraction"] = f_post
    f.attrs["evidence_cut_prior_fraction"] = f_prior

print(f"updated evidence in {opts.constrained_file}")

