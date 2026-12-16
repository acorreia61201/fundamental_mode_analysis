# Ringdown mode comparison

## Combined posterior from all runs

![Combined posterior from all runs](combined_common.png)

## Combined posterior from all cut runs

From the posterior_cut.hdf files, each run weighted by its corrected
evidence.

![Combined posterior from all cut runs](combined_common_cut.png)

## Is at least one other mode detectable?

The natural-log Bayes factor of the $`N_k`$ runs $`k`$ with at least one mode besides the 220 against the $`N_j`$ 220-only runs $`j`$ (qnm220-\*, qnmd220-\*): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$. Rows are sorted by $`\log \mathcal{B}`$.

| Runs | ln B | N_k | N_j |
|---|---:|---:|---:|
| unconstrained | 1.152 ± 0.021 | 54 | 6 |
| constrained | 1.112 ± 0.020 | 54 | 6 |

## Evidences for specific modes

The natural-log Bayes factor of each mode, $`\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}`$, where the $`N_{lmn}`$ runs $`k`$ contain the mode and the $`N_0`$ runs $`j`$ don't. For the 330, 210 and 221, only the runs whose modes beyond the 220 are the 330, 210 and/or 221 are used (the 220-only runs included); for the 440, only the runs whose modes beyond the 220 are the 330, 210 and/or 440. Rows are sorted by $`\log \mathcal{B}`$.

| Mode | ln B | N_lmn | N_0 |
|---|---:|---:|---:|
| 330 (unconstrained) | 1.922 ± 0.021 | 24 | 24 |
| 330 (constrained) | 1.766 ± 0.020 | 24 | 24 |
| 210 (unconstrained) | 0.817 ± 0.026 | 24 | 24 |
| 210 (constrained) | 0.164 ± 0.025 | 24 | 24 |
| 440 (constrained) | -0.884 ± 0.030 | 6 | 24 |
| 221 (unconstrained) | -0.983 ± 0.032 | 24 | 24 |
| 221 (constrained) | -1.018 ± 0.024 | 24 | 24 |
| 440 (unconstrained) | -1.231 ± 0.031 | 6 | 24 |

## Is there support for the highly precessing case?

The natural-log Bayes factor of the $`N_k`$ constrained 220+210, 220+210+221 and 220+210+320 runs $`k`$ (with and without the negative mode) against all $`N_j`$ constrained runs $`j`$ (the runs $`k`$ included): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$.

ln B = -0.513 ± 0.019, with N_k = 18 and N_j = 60.

## Log evidence

Δ ln Z is each run's log evidence minus that of the matching 220-only run
(the natural-log Bayes factor against the 220-only model). The
constrained rows are from the posterior_cut.hdf files: the posteriors cut
on the intrinsic amplitudes ringdown__amp<lmn> (all modes but 220 and 221),
with their evidences corrected for the restricted prior (each file's
evidence_cut_constraint attribute records its cut). Runs with no mode
beyond the 220 and 221 have no cut, so they appear only once.
Rows are sorted by Δ ln Z.

| Run | ln Z | Δ ln Z |
|---|---:|---:|
| 220+330+210 | 6433465.661 ± 0.041 | 3.305 ± 0.043 |
| 220+330+210, negative mode | 6433465.442 ± 0.043 | 3.184 ± 0.064 |
| 220+330+210 (constrained) | 6433465.218 ± 0.041 | 2.861 ± 0.044 |
| 220+330+210, negative mode (constrained) | 6433465.085 ± 0.044 | 2.827 ± 0.064 |
| 220+330, negative mode (constrained) | 6433464.819 ± 0.046 | 2.561 ± 0.066 |
| 220+330+210+221, negative mode | 6433464.675 ± 0.072 | 2.417 ± 0.086 |
| 220+330 (constrained) | 6433464.729 ± 0.039 | 2.372 ± 0.042 |
| 220+210+320 | 6433464.466 ± 0.028 | 2.110 ± 0.032 |
| 220+330, negative mode | 6433464.352 ± 0.046 | 2.094 ± 0.066 |
| 220+210+320, negative mode | 6433464.325 ± 0.050 | 2.067 ± 0.069 |
| 220+210+320, negative mode (constrained) | 6433464.188 ± 0.051 | 1.930 ± 0.069 |
| 220+330+210+221, negative mode (constrained) | 6433464.175 ± 0.072 | 1.917 ± 0.086 |
| 220+330 | 6433464.266 ± 0.039 | 1.910 ± 0.042 |
| 220+330+210+221 | 6433464.109 ± 0.048 | 1.753 ± 0.050 |
| 220+330, negative mode, 2 wavelet (constrained) | 6433463.957 ± 0.077 | 1.699 ± 0.090 |
| 220+210+320 (constrained) | 6433464.042 ± 0.029 | 1.686 ± 0.033 |
| 220+330+210, negative mode, 2 wavelet (constrained) | 6433463.848 ± 0.060 | 1.590 ± 0.076 |
| 220+330+221, negative mode (constrained) | 6433463.834 ± 0.021 | 1.576 ± 0.052 |
| 220+330+221 (constrained) | 6433463.746 ± 0.033 | 1.390 ± 0.036 |
| 220+330+210, negative mode, 2 wavelet | 6433463.573 ± 0.060 | 1.316 ± 0.076 |
| 220+330, 2 wavelet (constrained) | 6433463.665 ± 0.070 | 1.309 ± 0.072 |
| 220+330+210+221 (constrained) | 6433463.640 ± 0.048 | 1.283 ± 0.051 |
| 220+330, negative mode, 2 wavelet | 6433463.486 ± 0.077 | 1.228 ± 0.090 |
| 220+440, negative mode (constrained) | 6433463.421 ± 0.051 | 1.163 ± 0.069 |
| 220+330+221, negative mode | 6433463.370 ± 0.021 | 1.113 ± 0.052 |
| 220+440 (constrained) | 6433463.453 ± 0.033 | 1.097 ± 0.036 |
| 220+210+320, 2 wavelet (constrained) | 6433463.358 ± 0.070 | 1.002 ± 0.071 |
| 220+330+210, 2 wavelet | 6433463.350 ± 0.060 | 0.994 ± 0.062 |
| 220+330+221 | 6433463.331 ± 0.033 | 0.975 ± 0.036 |
| 220+330+210, 2 wavelet (constrained) | 6433463.215 ± 0.060 | 0.859 ± 0.062 |
| 220+440, negative mode | 6433463.100 ± 0.051 | 0.842 ± 0.069 |
| 220+330, 2 wavelet | 6433463.198 ± 0.070 | 0.841 ± 0.072 |
| 220+210+320, 2 wavelet | 6433463.147 ± 0.069 | 0.790 ± 0.071 |
| 220+440 | 6433463.119 ± 0.033 | 0.763 ± 0.036 |
| 220+210+320, negative mode, 2 wavelet (constrained) | 6433462.982 ± 0.072 | 0.724 ± 0.086 |
| 220+210+320, negative mode, 2 wavelet | 6433462.963 ± 0.072 | 0.705 ± 0.086 |
| 220+210, negative mode, 2 wavelet (constrained) | 6433462.904 ± 0.067 | 0.646 ± 0.082 |
| 220+330+221, negative mode, 2 wavelet (constrained) | 6433462.792 ± 0.012 | 0.534 ± 0.049 |
| 220+210+221, negative mode, 2 wavelet (constrained) | 6433462.667 ± 0.049 | 0.409 ± 0.068 |
| 220+440, negative mode, 2 wavelet (constrained) | 6433462.664 ± 0.076 | 0.407 ± 0.089 |
| 220+210, negative mode, 2 wavelet | 6433462.603 ± 0.067 | 0.345 ± 0.082 |
| 220+221, negative mode, 2 wavelet | 6433462.568 ± 0.022 | 0.310 ± 0.052 |
| 220+330+210+221, negative mode, 2 wavelet | 6433462.529 ± 0.071 | 0.271 ± 0.085 |
| 220+330+210+221, negative mode, 2 wavelet (constrained) | 6433462.517 ± 0.071 | 0.259 ± 0.086 |
| 220, 2 wavelet | 6433462.562 ± 0.044 | 0.206 ± 0.046 |
| 220+330+221, negative mode, 2 wavelet | 6433462.380 ± 0.011 | 0.122 ± 0.049 |
| 220+221, negative mode | 6433462.374 ± 0.056 | 0.116 ± 0.073 |
| 220+440, negative mode, 2 wavelet | 6433462.329 ± 0.075 | 0.071 ± 0.089 |
| 220+210 (constrained) | 6433462.397 ± 0.065 | 0.040 ± 0.067 |
| 220+210+221, negative mode, 2 wavelet | 6433462.265 ± 0.048 | 0.007 ± 0.068 |
| 220 | 6433462.356 ± 0.016 | 0 (reference) |
| 220, negative mode | 6433462.258 ± 0.047 | 0 (reference) |
| 220+330+210+221, 2 wavelet | 6433462.349 ± 0.075 | -0.007 ± 0.076 |
| 220+440, 2 wavelet (constrained) | 6433462.319 ± 0.057 | -0.038 ± 0.059 |
| 220+210, 2 wavelet (constrained) | 6433462.315 ± 0.051 | -0.041 ± 0.053 |
| 220+210, negative mode (constrained) | 6433462.217 ± 0.066 | -0.041 ± 0.081 |
| 220+210, negative mode | 6433462.194 ± 0.065 | -0.064 ± 0.081 |
| 220+210 | 6433462.221 ± 0.065 | -0.135 ± 0.067 |
| 220, negative mode, 2 wavelet | 6433462.111 ± 0.036 | -0.147 ± 0.059 |
| 220+330+221, 2 wavelet (constrained) | 6433462.187 ± 0.058 | -0.169 ± 0.060 |
| 220+330+210+221, 2 wavelet (constrained) | 6433462.099 ± 0.075 | -0.257 ± 0.077 |
| 220+440, 2 wavelet | 6433462.091 ± 0.057 | -0.265 ± 0.059 |
| 220+330+210, negative mode, 3 wavelet (constrained) | 6433461.975 ± 0.074 | -0.282 ± 0.088 |
| 220, 3 wavelet | 6433461.976 ± 0.019 | -0.381 ± 0.025 |
| 220+210, 2 wavelet | 6433461.918 ± 0.051 | -0.439 ± 0.053 |
| 220+221, 2 wavelet | 6433461.849 ± 0.074 | -0.507 ± 0.076 |
| 220+330+221, 2 wavelet | 6433461.773 ± 0.058 | -0.583 ± 0.060 |
| 220+221 | 6433461.720 ± 0.058 | -0.636 ± 0.060 |
| 220+210+221, 2 wavelet (constrained) | 6433461.709 ± 0.057 | -0.647 ± 0.059 |
| 220+210+221, negative mode | 6433461.611 ± 0.058 | -0.647 ± 0.074 |
| 220+330+210, 3 wavelet | 6433461.551 ± 0.062 | -0.805 ± 0.064 |
| 220+210+221, negative mode (constrained) | 6433461.425 ± 0.058 | -0.833 ± 0.075 |
| 220+210+221, 2 wavelet | 6433461.474 ± 0.056 | -0.882 ± 0.059 |
| 220+330+210, 3 wavelet (constrained) | 6433461.453 ± 0.063 | -0.903 ± 0.065 |
| 220+330+210, negative mode, 3 wavelet | 6433461.289 ± 0.074 | -0.969 ± 0.087 |
| 220+210+221 | 6433461.374 ± 0.005 | -0.982 ± 0.016 |
| 220+210+221 (constrained) | 6433461.365 ± 0.007 | -0.991 ± 0.017 |
| 220+210+320, negative mode, 3 wavelet | 6433461.213 ± 0.060 | -1.045 ± 0.076 |
| 220+210+320, 3 wavelet (constrained) | 6433461.274 ± 0.047 | -1.083 ± 0.049 |
| 220+330, negative mode, 3 wavelet (constrained) | 6433461.136 ± 0.067 | -1.122 ± 0.082 |
| 220+210+320, negative mode, 3 wavelet (constrained) | 6433461.094 ± 0.060 | -1.164 ± 0.076 |
| 220, negative mode, 3 wavelet | 6433460.880 ± 0.069 | -1.377 ± 0.084 |
| 220+330, 3 wavelet (constrained) | 6433460.916 ± 0.036 | -1.440 ± 0.039 |
| 220+210, 3 wavelet (constrained) | 6433460.838 ± 0.055 | -1.519 ± 0.057 |
| 220+210+320, 3 wavelet | 6433460.829 ± 0.046 | -1.527 ± 0.049 |
| 220+330, negative mode, 3 wavelet | 6433460.726 ± 0.067 | -1.532 ± 0.082 |
| 220+221, negative mode, 3 wavelet | 6433460.670 ± 0.069 | -1.588 ± 0.084 |
| 220+210, 3 wavelet | 6433460.672 ± 0.055 | -1.684 ± 0.057 |
| 220+330+210+221, 3 wavelet | 6433460.633 ± 0.062 | -1.723 ± 0.064 |
| 220+210+221, 3 wavelet (constrained) | 6433460.612 ± 0.046 | -1.744 ± 0.049 |
| 220+330+221, negative mode, 3 wavelet (constrained) | 6433460.502 ± 0.050 | -1.756 ± 0.069 |
| 220+221, 3 wavelet | 6433460.582 ± 0.028 | -1.775 ± 0.032 |
| 220+330+210+221, 3 wavelet (constrained) | 6433460.574 ± 0.062 | -1.783 ± 0.064 |
| 220+330, 3 wavelet | 6433460.545 ± 0.036 | -1.812 ± 0.039 |
| 220+210+221, 3 wavelet | 6433460.443 ± 0.046 | -1.914 ± 0.049 |
| 220+440, 3 wavelet (constrained) | 6433460.392 ± 0.069 | -1.964 ± 0.070 |
| 220+440, negative mode, 3 wavelet (constrained) | 6433460.237 ± 0.077 | -2.021 ± 0.091 |
| 220+330+221, negative mode, 3 wavelet | 6433460.121 ± 0.050 | -2.137 ± 0.069 |
| 220+330+221, 3 wavelet (constrained) | 6433460.138 ± 0.070 | -2.218 ± 0.071 |
| 220+330+210+221, negative mode, 3 wavelet | 6433460.039 ± 0.054 | -2.219 ± 0.072 |
| 220+440, negative mode, 3 wavelet | 6433460.018 ± 0.077 | -2.240 ± 0.090 |
| 220+330+210+221, negative mode, 3 wavelet (constrained) | 6433459.954 ± 0.055 | -2.304 ± 0.072 |
| 220+440, 3 wavelet | 6433459.943 ± 0.069 | -2.413 ± 0.070 |
| 220+330+221, 3 wavelet | 6433459.719 ± 0.069 | -2.637 ± 0.071 |
| 220+210, negative mode, 3 wavelet (constrained) | 6433459.604 ± 0.054 | -2.654 ± 0.071 |
| 220+210, negative mode, 3 wavelet | 6433459.527 ± 0.053 | -2.731 ± 0.071 |
| 220+210+221, negative mode, 3 wavelet | 6433459.356 ± 0.027 | -2.902 ± 0.054 |
| 220+210+221, negative mode, 3 wavelet (constrained) | 6433459.097 ± 0.028 | -3.161 ± 0.055 |

### Skipped runs

- qnm220-4wavelet: no .hdf file
- qnm220_210-4wavelet: no .hdf file
- qnm220_210_221-4wavelet: no .hdf file
- qnm220_210_320-4wavelet: no .hdf file
- qnm220_221-4wavelet: no .hdf file
- qnm220_330-4wavelet: no .hdf file
- qnm220_330_210-4wavelet: no .hdf file
- qnm220_330_210_221-4wavelet: no .hdf file
- qnm220_330_210_440-1wavelet: no .hdf file
- qnm220_330_210_440-2wavelet: no .hdf file
- qnm220_330_210_440-3wavelet: no .hdf file
- qnm220_330_210_440-4wavelet: no .hdf file
- qnm220_330_221-4wavelet: no .hdf file
- qnm220_330_440-1wavelet: no .hdf file
- qnm220_330_440-2wavelet: no .hdf file
- qnm220_330_440-3wavelet: no .hdf file
- qnm220_330_440-4wavelet: no .hdf file
- qnm220_440-4wavelet: no .hdf file
- qnmd220-4wavelet: no .hdf file
- qnmd220_210-4wavelet: no .hdf file
- qnmd220_210_221-4wavelet: no .hdf file
- qnmd220_210_320-4wavelet: no .hdf file
- qnmd220_221-4wavelet: no .hdf file
- qnmd220_330-4wavelet: no .hdf file
- qnmd220_330_210-4wavelet: no .hdf file
- qnmd220_330_210_221-4wavelet: no .hdf file
- qnmd220_330_210_440-1wavelet: no .hdf file
- qnmd220_330_210_440-2wavelet: no .hdf file
- qnmd220_330_210_440-3wavelet: no .hdf file
- qnmd220_330_210_440-4wavelet: no .hdf file
- qnmd220_330_221-4wavelet: no .hdf file
- qnmd220_330_440-1wavelet: no .hdf file
- qnmd220_330_440-2wavelet: no .hdf file
- qnmd220_330_440-3wavelet: no .hdf file
- qnmd220_330_440-4wavelet: no .hdf file
- qnmd220_440-4wavelet: no .hdf file
- constrained: qnm220-4wavelet: no .hdf file
- constrained: qnm220_210-4wavelet: no .hdf file
- constrained: qnm220_210_221-4wavelet: no .hdf file
- constrained: qnm220_210_320-4wavelet: no .hdf file
- constrained: qnm220_221-4wavelet: no .hdf file
- constrained: qnm220_330-4wavelet: no .hdf file
- constrained: qnm220_330_210-4wavelet: no .hdf file
- constrained: qnm220_330_210_221-4wavelet: no .hdf file
- constrained: qnm220_330_210_440-1wavelet: no .hdf file
- constrained: qnm220_330_210_440-2wavelet: no .hdf file
- constrained: qnm220_330_210_440-3wavelet: no .hdf file
- constrained: qnm220_330_210_440-4wavelet: no .hdf file
- constrained: qnm220_330_221-4wavelet: no .hdf file
- constrained: qnm220_330_440-1wavelet: no .hdf file
- constrained: qnm220_330_440-2wavelet: no .hdf file
- constrained: qnm220_330_440-3wavelet: no .hdf file
- constrained: qnm220_330_440-4wavelet: no .hdf file
- constrained: qnm220_440-4wavelet: no .hdf file
- constrained: qnmd220-4wavelet: no .hdf file
- constrained: qnmd220_210-4wavelet: no .hdf file
- constrained: qnmd220_210_221-4wavelet: no .hdf file
- constrained: qnmd220_210_320-4wavelet: no .hdf file
- constrained: qnmd220_221-4wavelet: no .hdf file
- constrained: qnmd220_330-4wavelet: no .hdf file
- constrained: qnmd220_330_210-4wavelet: no .hdf file
- constrained: qnmd220_330_210_221-4wavelet: no .hdf file
- constrained: qnmd220_330_210_440-1wavelet: no .hdf file
- constrained: qnmd220_330_210_440-2wavelet: no .hdf file
- constrained: qnmd220_330_210_440-3wavelet: no .hdf file
- constrained: qnmd220_330_210_440-4wavelet: no .hdf file
- constrained: qnmd220_330_221-4wavelet: no .hdf file
- constrained: qnmd220_330_440-1wavelet: no .hdf file
- constrained: qnmd220_330_440-2wavelet: no .hdf file
- constrained: qnmd220_330_440-3wavelet: no .hdf file
- constrained: qnmd220_330_440-4wavelet: no .hdf file
- constrained: qnmd220_440-4wavelet: no .hdf file
