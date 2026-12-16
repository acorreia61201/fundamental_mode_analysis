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
| constrained | 0.039 ± 0.032 | 54 | 6 |
| unconstrained | -0.221 ± 0.032 | 54 | 6 |

## Evidences for specific modes

The natural-log Bayes factor of each mode, $`\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}`$, where the $`N_{lmn}`$ runs $`k`$ contain the mode and the $`N_0`$ runs $`j`$ don't. For the 330, 210 and 221, only the runs whose modes beyond the 220 are the 330, 210 and/or 221 are used (the 220-only runs included); for the 440, only the runs whose modes beyond the 220 are the 330, 210 and/or 440. Rows are sorted by $`\log \mathcal{B}`$.

| Mode | ln B | N_lmn | N_0 |
|---|---:|---:|---:|
| 330 (constrained) | 0.698 ± 0.026 | 24 | 24 |
| 330 (unconstrained) | 0.416 ± 0.027 | 24 | 24 |
| 210 (unconstrained) | 0.175 ± 0.028 | 24 | 24 |
| 210 (constrained) | 0.142 ± 0.029 | 24 | 24 |
| 440 (constrained) | -0.794 ± 0.036 | 6 | 24 |
| 440 (unconstrained) | -0.961 ± 0.036 | 6 | 24 |
| 221 (unconstrained) | -1.051 ± 0.024 | 24 | 24 |
| 221 (constrained) | -1.159 ± 0.024 | 24 | 24 |

## Is there support for the highly precessing case?

The natural-log Bayes factor of the $`N_k`$ constrained 220+210, 220+210+221 and 220+210+320 runs $`k`$ (with and without the negative mode) against all $`N_j`$ constrained runs $`j`$ (the runs $`k`$ included): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$.

ln B = -0.282 ± 0.021, with N_k = 18 and N_j = 60.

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
| 220+330+210 (constrained) | 6433471.399 ± 0.047 | 1.149 ± 0.069 |
| 220+330+210, negative mode (constrained) | 6433471.158 ± 0.066 | 0.913 ± 0.078 |
| 220+330+210, negative mode | 6433471.046 ± 0.066 | 0.802 ± 0.078 |
| 220+330+210 | 6433470.975 ± 0.046 | 0.726 ± 0.068 |
| 220+330 (constrained) | 6433470.961 ± 0.056 | 0.711 ± 0.075 |
| 220+330, negative mode (constrained) | 6433470.915 ± 0.041 | 0.671 ± 0.058 |
| 220+330 | 6433470.530 ± 0.056 | 0.280 ± 0.075 |
| 220+330, negative mode | 6433470.426 ± 0.041 | 0.181 ± 0.058 |
| 220+210+320 (constrained) | 6433470.388 ± 0.059 | 0.138 ± 0.077 |
| 220+210 (constrained) | 6433470.250 ± 0.058 | 0.001 ± 0.076 |
| 220 | 6433470.250 ± 0.050 | 0 (reference) |
| 220, negative mode | 6433470.244 ± 0.041 | 0 (reference) |
| 220+210+320, negative mode (constrained) | 6433470.244 ± 0.061 | -0.001 ± 0.074 |
| 220+210+320 | 6433470.241 ± 0.058 | -0.009 ± 0.077 |
| 220+210+320, negative mode | 6433470.177 ± 0.061 | -0.067 ± 0.073 |
| 220+210, negative mode (constrained) | 6433470.146 ± 0.047 | -0.098 ± 0.063 |
| 220+210 | 6433470.068 ± 0.058 | -0.182 ± 0.076 |
| 220+210, negative mode | 6433470.041 ± 0.047 | -0.203 ± 0.063 |
| 220+440 (constrained) | 6433469.999 ± 0.052 | -0.250 ± 0.072 |
| 220+440, negative mode (constrained) | 6433469.935 ± 0.044 | -0.310 ± 0.060 |
| 220+221, negative mode | 6433469.859 ± 0.051 | -0.385 ± 0.066 |
| 220+330+210+221 (constrained) | 6433469.843 ± 0.016 | -0.407 ± 0.052 |
| 220+330+210+221, negative mode (constrained) | 6433469.818 ± 0.062 | -0.426 ± 0.075 |
| 220+330+221, negative mode (constrained) | 6433469.816 ± 0.055 | -0.428 ± 0.068 |
| 220+330+210+221, negative mode | 6433469.771 ± 0.062 | -0.473 ± 0.074 |
| 220+330+210+221 | 6433469.587 ± 0.014 | -0.663 ± 0.052 |
| 220+440 | 6433469.557 ± 0.052 | -0.692 ± 0.072 |
| 220+440, negative mode | 6433469.535 ± 0.044 | -0.709 ± 0.060 |
| 220+221 | 6433469.475 ± 0.031 | -0.775 ± 0.059 |
| 220+330+221, negative mode | 6433469.394 ± 0.055 | -0.851 ± 0.068 |
| 220+210+221, negative mode | 6433469.329 ± 0.008 | -0.915 ± 0.042 |
| 220+210+221, negative mode (constrained) | 6433469.281 ± 0.010 | -0.963 ± 0.042 |
| 220+210+221 (constrained) | 6433469.210 ± 0.042 | -1.040 ± 0.066 |
| 220+330+221 (constrained) | 6433469.193 ± 0.059 | -1.057 ± 0.077 |
| 220+210+221 | 6433469.039 ± 0.042 | -1.210 ± 0.065 |
| 220+330+210, negative mode, 2 wavelet (constrained) | 6433468.772 ± 0.055 | -1.472 ± 0.069 |
| 220+330+221 | 6433468.771 ± 0.059 | -1.479 ± 0.077 |
| 220+330, negative mode, 2 wavelet (constrained) | 6433468.640 ± 0.022 | -1.604 ± 0.047 |
| 220+330, 2 wavelet (constrained) | 6433468.636 ± 0.009 | -1.613 ± 0.051 |
| 220+330+210, 2 wavelet (constrained) | 6433468.451 ± 0.055 | -1.798 ± 0.074 |
| 220+330+210, negative mode, 2 wavelet | 6433468.420 ± 0.055 | -1.824 ± 0.068 |
| 220, negative mode, 2 wavelet | 6433468.331 ± 0.036 | -1.913 ± 0.055 |
| 220+330, negative mode, 2 wavelet | 6433468.199 ± 0.022 | -2.045 ± 0.047 |
| 220+210+320, negative mode, 2 wavelet (constrained) | 6433468.185 ± 0.026 | -2.059 ± 0.049 |
| 220+330, 2 wavelet | 6433468.189 ± 0.009 | -2.060 ± 0.051 |
| 220+210+320, 2 wavelet (constrained) | 6433468.167 ± 0.055 | -2.082 ± 0.074 |
| 220+330+210, 2 wavelet | 6433468.091 ± 0.054 | -2.159 ± 0.074 |
| 220, 2 wavelet | 6433468.067 ± 0.061 | -2.182 ± 0.079 |
| 220+210+320, 2 wavelet | 6433467.949 ± 0.054 | -2.301 ± 0.074 |
| 220+210, negative mode, 2 wavelet (constrained) | 6433467.930 ± 0.020 | -2.315 ± 0.046 |
| 220+210+320, negative mode, 2 wavelet | 6433467.928 ± 0.025 | -2.316 ± 0.048 |
| 220+210, negative mode, 2 wavelet | 6433467.806 ± 0.020 | -2.438 ± 0.046 |
| 220+440, negative mode, 2 wavelet (constrained) | 6433467.743 ± 0.067 | -2.501 ± 0.078 |
| 220+210, 2 wavelet (constrained) | 6433467.723 ± 0.057 | -2.527 ± 0.076 |
| 220+440, 2 wavelet (constrained) | 6433467.682 ± 0.038 | -2.568 ± 0.063 |
| 220+221, negative mode, 2 wavelet | 6433467.661 ± 0.057 | -2.583 ± 0.070 |
| 220+210, 2 wavelet | 6433467.616 ± 0.057 | -2.633 ± 0.076 |
| 220+330+210+221, negative mode, 2 wavelet (constrained) | 6433467.568 ± 0.036 | -2.676 ± 0.054 |
| 220+330+210+221, 2 wavelet (constrained) | 6433467.516 ± 0.037 | -2.734 ± 0.062 |
| 220+210+221, 2 wavelet (constrained) | 6433467.312 ± 0.062 | -2.938 ± 0.080 |
| 220+440, negative mode, 2 wavelet | 6433467.290 ± 0.067 | -2.954 ± 0.078 |
| 220+221, 2 wavelet | 6433467.290 ± 0.031 | -2.959 ± 0.059 |
| 220+440, 2 wavelet | 6433467.220 ± 0.038 | -3.030 ± 0.063 |
| 220+330+221, negative mode, 2 wavelet (constrained) | 6433467.201 ± 0.046 | -3.043 ± 0.062 |
| 220+330+210+221, negative mode, 2 wavelet | 6433467.190 ± 0.035 | -3.054 ± 0.054 |
| 220+330+221, 2 wavelet (constrained) | 6433467.114 ± 0.070 | -3.136 ± 0.086 |
| 220+210+221, 2 wavelet | 6433467.049 ± 0.062 | -3.200 ± 0.080 |
| 220+330+210+221, 2 wavelet | 6433467.031 ± 0.036 | -3.218 ± 0.062 |
| 220+210+221, negative mode, 2 wavelet | 6433467.003 ± 0.055 | -3.242 ± 0.069 |
| 220+330+221, negative mode, 2 wavelet | 6433466.787 ± 0.046 | -3.458 ± 0.062 |
| 220+210+221, negative mode, 2 wavelet (constrained) | 6433466.767 ± 0.055 | -3.477 ± 0.069 |
| 220+330+221, 2 wavelet | 6433466.682 ± 0.070 | -3.567 ± 0.086 |
| 220+330+210, negative mode, 3 wavelet | 6433466.395 ± 0.058 | -3.849 ± 0.071 |
| 220+330+210, negative mode, 3 wavelet (constrained) | 6433466.350 ± 0.059 | -3.894 ± 0.072 |
| 220+210+320, negative mode, 3 wavelet (constrained) | 6433466.100 ± 0.051 | -4.144 ± 0.066 |
| 220+330, negative mode, 3 wavelet (constrained) | 6433466.050 ± 0.064 | -4.194 ± 0.076 |
| 220, negative mode, 3 wavelet | 6433465.954 ± 0.058 | -4.291 ± 0.071 |
| 220+330, 3 wavelet (constrained) | 6433465.830 ± 0.067 | -4.420 ± 0.084 |
| 220+210+320, negative mode, 3 wavelet | 6433465.792 ± 0.051 | -4.452 ± 0.065 |
| 220+210, 3 wavelet (constrained) | 6433465.772 ± 0.038 | -4.477 ± 0.063 |
| 220, 3 wavelet | 6433465.715 ± 0.075 | -4.535 ± 0.090 |
| 220+330, negative mode, 3 wavelet | 6433465.585 ± 0.064 | -4.659 ± 0.076 |
| 220+330+210, 3 wavelet (constrained) | 6433465.555 ± 0.062 | -4.695 ± 0.080 |
| 220+210+320, 3 wavelet (constrained) | 6433465.540 ± 0.049 | -4.709 ± 0.070 |
| 220+330, 3 wavelet | 6433465.536 ± 0.067 | -4.713 ± 0.084 |
| 220+210, 3 wavelet | 6433465.392 ± 0.038 | -4.858 ± 0.063 |
| 220+210, negative mode, 3 wavelet (constrained) | 6433465.372 ± 0.030 | -4.872 ± 0.051 |
| 220+221, negative mode, 3 wavelet | 6433465.348 ± 0.047 | -4.896 ± 0.062 |
| 220+210+320, 3 wavelet | 6433465.352 ± 0.049 | -4.898 ± 0.070 |
| 220+330+210, 3 wavelet | 6433465.277 ± 0.062 | -4.972 ± 0.079 |
| 220+210, negative mode, 3 wavelet | 6433465.215 ± 0.029 | -5.029 ± 0.051 |
| 220+440, 3 wavelet (constrained) | 6433465.128 ± 0.045 | -5.122 ± 0.067 |
| 220+330+210+221, 3 wavelet (constrained) | 6433465.103 ± 0.070 | -5.146 ± 0.086 |
| 220+440, negative mode, 3 wavelet (constrained) | 6433465.097 ± 0.073 | -5.147 ± 0.084 |
| 220+330+221, 3 wavelet (constrained) | 6433465.073 ± 0.035 | -5.177 ± 0.061 |
| 220+330+210+221, negative mode, 3 wavelet | 6433465.028 ± 0.072 | -5.216 ± 0.083 |
| 220+330+221, negative mode, 3 wavelet (constrained) | 6433464.996 ± 0.058 | -5.249 ± 0.071 |
| 220+221, 3 wavelet | 6433464.998 ± 0.069 | -5.252 ± 0.085 |
| 220+330+210+221, negative mode, 3 wavelet (constrained) | 6433464.965 ± 0.072 | -5.280 ± 0.083 |
| 220+330+221, 3 wavelet | 6433464.725 ± 0.035 | -5.525 ± 0.061 |
| 220+440, 3 wavelet | 6433464.706 ± 0.045 | -5.543 ± 0.067 |
| 220+330+221, negative mode, 3 wavelet | 6433464.683 ± 0.058 | -5.561 ± 0.071 |
| 220+330+210+221, 3 wavelet | 6433464.643 ± 0.070 | -5.607 ± 0.086 |
| 220+440, negative mode, 3 wavelet | 6433464.626 ± 0.073 | -5.619 ± 0.084 |
| 220+210+221, 3 wavelet | 6433464.567 ± 0.054 | -5.682 ± 0.074 |
| 220+210+221, negative mode, 3 wavelet | 6433464.561 ± 0.061 | -5.683 ± 0.073 |
| 220+210+221, negative mode, 3 wavelet (constrained) | 6433464.560 ± 0.061 | -5.684 ± 0.074 |
| 220+210+221, 3 wavelet (constrained) | 6433464.422 ± 0.054 | -5.827 ± 0.074 |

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
