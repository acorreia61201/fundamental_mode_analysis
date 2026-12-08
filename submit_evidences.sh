#!/bin/bash -l

# Add the spheroidal harmonics and extrinsic amplitudes to, and apply the
# extrinsic-amplitude cut and evidence correction to, every qnm* run of every
# GW190521 injection, using
# cut_all_evidences.py with 8 run directories processed at a time.
#
# Submit from the top-level fundamental_mode_analysis directory, where
# cut_all_evidences.py and recalc_evidences.py live:
#     sbatch submit_cut_evidences.sh
# Extra arguments are passed on to cut_all_evidences.py, e.g.
#     sbatch submit_cut_evidences.sh --dry-run
#     sbatch submit_cut_evidences.sh --overwrite
#
# One task with 8 cores: each of the 8 workers runs its pycbc commands on
# about one core and well under 2 GB (the samples of one INFERENCE.hdf and
# 1e5 prior draws); --mem-per-cpu=2G gives 16 GB in all.
#SBATCH --job-name=gw190521-cut-evidences
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem-per-cpu=2G
#SBATCH --partition=compute_zone2
#SBATCH --time=2-00:00:00
#SBATCH --output=gw190521-cut-evidences-%j.out
#SBATCH --error=gw190521-cut-evidences-%j.err

# Settings that depend on the installation; change these for your own: the
# conda installation, and the environment with pycbc installed from the
# skip-model-stats branch (for pycbc_inference_model_stats --skip-model).
CONDA_BASE=$HOME/miniforge3
CONDA_ENV=test
NJOBS=16

module purge

# Use SLURM's node-local tmp dir if available, fallback to /tmp
export TMPDIR="${SLURM_TMPDIR:-/tmp}/tmp_$SLURM_JOB_ID"
mkdir -p "$TMPDIR"
trap 'rm -rf "$TMPDIR"' EXIT

# Direct temporary and cache files to local space (avoid NFS issues)
export MPLCONFIGDIR="$TMPDIR/mpl"
export PYTHONPYCACHEPREFIX="$TMPDIR/pycache"
export NUMBA_CACHE_DIR="$TMPDIR/numba_cache"
export NUMBA_DISABLE_CACHE=1
export PYTHONDONTWRITEBYTECODE=1
# one thread per pycbc process, so the 8 workers fit on the 8 cores
export OMP_NUM_THREADS=1
export OPENBLAS_NUM_THREADS=1
export MKL_NUM_THREADS=1
# HDF5 file locking can fail on NFS; each file is only written by one worker
export HDF5_USE_FILE_LOCKING=FALSE

eval "$($CONDA_BASE/bin/conda shell.bash hook)"
conda activate $CONDA_ENV

# the paths below are relative to the top-level directory
cd "$SLURM_SUBMIT_DIR" || exit 1
for f in cut_all_evidences.py recalc_evidences.py; do
    if [ ! -f "$f" ]; then
        echo "$f not found in $PWD; submit from the fundamental_mode_analysis" \
             "directory" >&2
        exit 1
    fi
done

# the harmonics need pycbc_inference_model_stats --skip-model; stop if the
# environment doesn't have it rather than failing in every run directory
if ! pycbc_inference_model_stats --help 2>/dev/null | grep -q -- --skip-model; then
    echo "pycbc_inference_model_stats in $CONDA_ENV has no --skip-model;" \
         "install pycbc from the skip-model-stats branch" >&2
    exit 1
fi

shopt -s nullglob
INJECTIONS=(runs/gw190521_injections/*/)
if [ ${#INJECTIONS[@]} -eq 0 ]; then
    echo "no injection directories in runs/gw190521_injections" >&2
    exit 1
fi
echo "Injections: ${INJECTIONS[*]}"

# --include-220-only adds the qnm220-*/qnmd220-* runs, so that every qnm*
# run is processed. The workers share all the runs of all the injections.
python -u cut_all_evidences.py \
    --run-dir "${INJECTIONS[@]}" \
    --include-220-only \
    --jobs "$NJOBS" \
    --recalc-script recalc_evidences.py \
    "$@"

