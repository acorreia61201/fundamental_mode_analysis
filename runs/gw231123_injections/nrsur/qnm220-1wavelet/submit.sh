#!/bin/bash -l

#SBATCH --job-name=gw231123-nrsur-qnm220-1wavelet
# 192 tasks, one per physical core, on whichever nodes have room (no fixed
# number of tasks per node, so that the job can start on the cores that are
# free), sharing the nodes with other jobs; bind_to_allocation.sh keeps each
# rank on its own allocated core. Each rank needs about 2 GB; each task is
# allocated both hardware threads of its core, so --mem-per-cpu=1500M
# gives each twice that.
#SBATCH --ntasks=192
#SBATCH --mem-per-cpu=1500M
#SBATCH --partition=compute_zone2
#SBATCH --cpus-per-task=1
#SBATCH --hint=nomultithread
#SBATCH --time=14-00:00:00
#SBATCH --output=gw231123-nrsur-qnm220-1wavelet-%j.out
#SBATCH --error=gw231123-nrsur-qnm220-1wavelet-%j.err

# Settings that depend on the installation; change these for your own:
# the conda installation, the environment with pycbc (installed from the
# speedup_margphasepol branch) and the wavelet_merger_model plugin, and a
# directory containing the NRSur7dq4 data file (NRSur7dq4.h5), which is needed
# to generate the injection.
CONDA_BASE=$HOME/miniforge3
CONDA_ENV=fundamental_fork
export LAL_DATA_PATH=/home/alcorrei/packages/surrogate

module purge

# Use SLURM's node-local tmp dir if available, fallback to /tmp
export TMPDIR="${SLURM_TMPDIR:-/tmp}/tmp_$SLURM_JOB_ID"
mkdir -p "$TMPDIR"

# Direct temporary and cache files to local space (avoid NFS issues)
export MPLCONFIGDIR="$TMPDIR/mpl"
export PYTHONPYCACHEPREFIX="$TMPDIR/pycache"
export NUMBA_CACHE_DIR="$TMPDIR/numba_cache"
export NUMBA_DISABLE_CACHE=1
export PYTHONDONTWRITEBYTECODE=1
export OMP_NUM_THREADS=1

eval "$($CONDA_BASE/bin/conda shell.bash hook)"
conda activate $CONDA_ENV

# the configs rely on pycbc fixes whose absence would be silently ignored:
# the injection taper, the ringdown t0, and the margphasepol polarization
# bounds; and on the speedups of the multimargphase model; stop if they are
# missing
python - <<'EOF' || exit 1
import inspect, sys
from pycbc.inject.inject import projector
from pycbc.waveform.ringdown import td_args
from pycbc.inference.models.gated_gaussian_noise import (
    GatedGaussianMultimodeMargPhase, GatedGaussianMultimodeMargPhasePol)
if 'inj.get(' in inspect.getsource(projector) or 't0' not in td_args or \
        'polarization_bounds' not in inspect.signature(
            GatedGaussianMultimodeMargPhasePol).parameters or \
        not hasattr(GatedGaussianMultimodeMargPhase, '_det_inner_products'):
    sys.exit('the installed pycbc does not have the injection taper, ringdown '
             't0, polarization bounds, or multimargphase speedups; reinstall '
             'it from the speedup_margphasepol branch')
EOF

# MPI over TCP on the cluster's network
export OMPI_MCA_pml=ob1
export OMPI_MCA_btl=self,tcp
export OMPI_MCA_btl_tcp_if_include=10.59.0.0/16

# the config files use paths relative to this directory
cd "$SLURM_SUBMIT_DIR"

# By default, mpirun binds ranks to cores starting from core 0 on every node,
# regardless of which CPUs Slurm allocated to the job (the allocation is not
# enforced by cgroups), so ranks of different jobs end up sharing cores.
# Instead, mpirun is run with --bind-to none, so each rank starts with the
# job's allocation on its node, and bind_to_allocation.sh binds each rank to
# its own core within it.
mpirun -np $SLURM_NTASKS --bind-to none -- \
    ../../../../bind_to_allocation.sh \
    "$CONDA_PREFIX/bin/pycbc_inference" \
    --config-files \
        ../../../../configs/model.ini \
        ../../../../configs/sampler.ini \
        ../../../../configs/data-gw231123_common.ini \
        ../../../../configs/data-gw231123_nrsur.ini \
        ../../../../configs/gate_fixed_edge_1s.ini \
        ../../../../configs/prior_common.ini \
        ../../../../configs/prior_ringdown_220.ini \
        ../../../../configs/prior_inspiral_1wavelet.ini \
    --seed 235808 \
    --output-file INFERENCE.hdf \
    --use-mpi --verbose
