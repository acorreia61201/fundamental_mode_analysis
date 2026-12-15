# Ringdown mode comparison

## Combined posterior from all runs

![Combined posterior from all runs](combined_common.png)

## Combined posterior from all cut runs

From the posterior_cut.hdf files, each run weighted by its corrected
evidence.

![Combined posterior from all cut runs](combined_common_cut.png)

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
| 220+210, negative mode (constrained) | 6433475.643 ± 0.059 | 0.193 ± 0.062 |
| [220+210, negative mode](wav1_d210.png) | 6433475.511 ± 0.059 | 0.061 ± 0.062 |
| [220](wav1_220.png) | 6433475.548 ± 0.056 | 0 (reference) |
| [220, negative mode](wav1_d220.png) | 6433475.451 ± 0.019 | 0 (reference) |
| 220+210 (constrained) | 6433475.520 ± 0.066 | -0.029 ± 0.087 |
| [220+210](wav1_210.png) | 6433475.459 ± 0.066 | -0.089 ± 0.087 |
| [220+221, negative mode](wav1_d221.png) | 6433475.058 ± 0.051 | -0.393 ± 0.055 |
| 220+210+320, negative mode (constrained) | 6433474.770 ± 0.035 | -0.681 ± 0.040 |
| 220+210+320 (constrained) | 6433474.808 ± 0.035 | -0.740 ± 0.066 |
| [220+210+320, negative mode](wav1_d210_320.png) | 6433474.404 ± 0.034 | -1.047 ± 0.039 |
| 220+210+221, negative mode (constrained) | 6433474.392 ± 0.034 | -1.058 ± 0.039 |
| [220+210+221, negative mode](wav1_d210_221.png) | 6433474.303 ± 0.033 | -1.148 ± 0.038 |
| [220+210+320](wav1_210_320.png) | 6433474.235 ± 0.034 | -1.314 ± 0.065 |
| [220+221](wav1_221.png) | 6433474.210 ± 0.060 | -1.339 ± 0.082 |
| [220+440](wav1_440.png) | 6433474.116 ± 0.032 | -1.432 ± 0.064 |
| [220+440, negative mode](wav1_d440.png) | 6433473.970 ± 0.040 | -1.481 ± 0.045 |
| 220+330, negative mode (constrained) | 6433473.771 ± 0.063 | -1.680 ± 0.066 |
| 220+330 (constrained) | 6433473.822 ± 0.024 | -1.726 ± 0.061 |
| 220+440 (constrained) | 6433473.804 ± 0.032 | -1.744 ± 0.064 |
| [220+330+210, negative mode](wav1_d330_210.png) | 6433473.653 ± 0.057 | -1.797 ± 0.060 |
| 220+330+210, negative mode (constrained) | 6433473.646 ± 0.057 | -1.805 ± 0.060 |
| 220+210+221 (constrained) | 6433473.703 ± 0.067 | -1.845 ± 0.087 |
| [220+210+221](wav1_210_221.png) | 6433473.648 ± 0.067 | -1.900 ± 0.087 |
| 220+440, negative mode (constrained) | 6433473.515 ± 0.040 | -1.935 ± 0.045 |
| 220+330+210 (constrained) | 6433473.533 ± 0.046 | -2.015 ± 0.072 |
| [220+330, negative mode](wav1_d330.png) | 6433473.424 ± 0.063 | -2.027 ± 0.066 |
| [220+330](wav1_330.png) | 6433473.452 ± 0.024 | -2.096 ± 0.061 |
| [220+330+210](wav1_330_210.png) | 6433473.207 ± 0.046 | -2.341 ± 0.072 |
| [220, negative mode, 2 wavelet](wav2_d220.png) | 6433473.064 ± 0.063 | -2.387 ± 0.066 |
| [220+210, negative mode, 2 wavelet](wav2_d210.png) | 6433472.858 ± 0.067 | -2.593 ± 0.070 |
| [220, 2 wavelet](wav2_220.png) | 6433472.935 ± 0.038 | -2.613 ± 0.068 |
| 220+210, negative mode, 2 wavelet (constrained) | 6433472.691 ± 0.067 | -2.760 ± 0.070 |
| 220+330+210+221, negative mode (constrained) | 6433472.684 ± 0.052 | -2.766 ± 0.056 |
| [220+210, 2 wavelet](wav2_210.png) | 6433472.711 ± 0.067 | -2.838 ± 0.087 |
| 220+330+221, negative mode (constrained) | 6433472.580 ± 0.045 | -2.871 ± 0.049 |
| [220+330+210+221, negative mode](wav1_d330_210_221.png) | 6433472.550 ± 0.052 | -2.901 ± 0.055 |
| [220+330+221, negative mode](wav1_d330_221.png) | 6433472.548 ± 0.045 | -2.903 ± 0.049 |
| 220+210, 2 wavelet (constrained) | 6433472.594 ± 0.067 | -2.955 ± 0.087 |
| [220+330+210+221](wav1_330_210_221.png) | 6433472.584 ± 0.038 | -2.964 ± 0.068 |
| 220+330+221 (constrained) | 6433472.536 ± 0.038 | -3.012 ± 0.067 |
| [220+330+221](wav1_330_221.png) | 6433472.502 ± 0.038 | -3.046 ± 0.067 |
| 220+330+210+221 (constrained) | 6433472.406 ± 0.039 | -3.143 ± 0.068 |
| [220+221, negative mode, 2 wavelet](wav2_d221.png) | 6433472.233 ± 0.012 | -3.218 ± 0.023 |
| 220+210+320, negative mode, 2 wavelet (constrained) | 6433472.176 ± 0.069 | -3.275 ± 0.072 |
| 220+210+320, 2 wavelet (constrained) | 6433471.976 ± 0.064 | -3.572 ± 0.085 |
| [220+210+320, negative mode, 2 wavelet](wav2_d210_320.png) | 6433471.690 ± 0.069 | -3.760 ± 0.071 |
| [220+440, negative mode, 2 wavelet](wav2_d440.png) | 6433471.537 ± 0.049 | -3.914 ± 0.053 |
| 220+210+221, 2 wavelet (constrained) | 6433471.582 ± 0.067 | -3.967 ± 0.087 |
| 220+330+210, 2 wavelet (constrained) | 6433471.539 ± 0.037 | -4.009 ± 0.067 |
| [220+221, 2 wavelet](wav2_221.png) | 6433471.510 ± 0.055 | -4.039 ± 0.078 |
| [220+210+320, 2 wavelet](wav2_210_320.png) | 6433471.440 ± 0.063 | -4.108 ± 0.085 |
| 220+330+210, negative mode, 2 wavelet (constrained) | 6433471.320 ± 0.065 | -4.130 ± 0.068 |
| [220+210+221, negative mode, 2 wavelet](wav2_d210_221.png) | 6433471.293 ± 0.019 | -4.158 ± 0.027 |
| [220+440, 2 wavelet](wav2_440.png) | 6433471.388 ± 0.050 | -4.160 ± 0.075 |
| 220+210+221, negative mode, 2 wavelet (constrained) | 6433471.291 ± 0.020 | -4.160 ± 0.028 |
| 220+440, 2 wavelet (constrained) | 6433471.338 ± 0.050 | -4.210 ± 0.075 |
| [220+330+210, 2 wavelet](wav2_330_210.png) | 6433471.276 ± 0.037 | -4.272 ± 0.067 |
| [220+210+221, 2 wavelet](wav2_210_221.png) | 6433471.269 ± 0.067 | -4.279 ± 0.087 |
| 220+440, negative mode, 2 wavelet (constrained) | 6433471.149 ± 0.049 | -4.302 ± 0.053 |
| [220+330+210, negative mode, 2 wavelet](wav2_d330_210.png) | 6433471.078 ± 0.065 | -4.373 ± 0.068 |
| 220+330, negative mode, 2 wavelet (constrained) | 6433470.736 ± 0.021 | -4.715 ± 0.028 |
| 220+330, 2 wavelet (constrained) | 6433470.820 ± 0.062 | -4.728 ± 0.083 |
| [220+330, negative mode, 2 wavelet](wav2_d330.png) | 6433470.487 ± 0.020 | -4.964 ± 0.028 |
| [220+330, 2 wavelet](wav2_330.png) | 6433470.529 ± 0.062 | -5.019 ± 0.083 |
| 220+330+210+221, negative mode, 2 wavelet (constrained) | 6433470.389 ± 0.024 | -5.061 ± 0.031 |
| [220, negative mode, 3 wavelet](wav3_d220.png) | 6433470.320 ± 0.078 | -5.131 ± 0.080 |
| [220, 3 wavelet](wav3_220.png) | 6433470.415 ± 0.027 | -5.134 ± 0.062 |
| [220+330+210+221, negative mode, 2 wavelet](wav2_d330_210_221.png) | 6433470.257 ± 0.023 | -5.194 ± 0.030 |
| 220+330+221, 2 wavelet (constrained) | 6433470.331 ± 0.076 | -5.217 ± 0.095 |
| [220+210, negative mode, 3 wavelet](wav3_d210.png) | 6433470.053 ± 0.032 | -5.398 ± 0.037 |
| [220+330+221, 2 wavelet](wav2_330_221.png) | 6433470.136 ± 0.076 | -5.413 ± 0.095 |
| 220+210, negative mode, 3 wavelet (constrained) | 6433469.915 ± 0.032 | -5.535 ± 0.038 |
| [220+330+210+221, 2 wavelet](wav2_330_210_221.png) | 6433469.921 ± 0.049 | -5.627 ± 0.074 |
| [220+330+221, negative mode, 2 wavelet](wav2_d330_221.png) | 6433469.740 ± 0.039 | -5.711 ± 0.044 |
| [220+210, 3 wavelet](wav3_210.png) | 6433469.783 ± 0.020 | -5.766 ± 0.059 |
| [220+221, negative mode, 3 wavelet](wav3_d221.png) | 6433469.682 ± 0.049 | -5.769 ± 0.052 |
| 220+330+221, negative mode, 2 wavelet (constrained) | 6433469.607 ± 0.040 | -5.843 ± 0.044 |
| 220+330+210+221, 2 wavelet (constrained) | 6433469.657 ± 0.050 | -5.891 ± 0.075 |
| 220+210, 3 wavelet (constrained) | 6433469.637 ± 0.021 | -5.911 ± 0.059 |
| 220+210+320, negative mode, 3 wavelet (constrained) | 6433469.430 ± 0.052 | -6.021 ± 0.056 |
| [220+210+320, negative mode, 3 wavelet](wav3_d210_320.png) | 6433469.149 ± 0.052 | -6.302 ± 0.055 |
| 220+210+320, 3 wavelet (constrained) | 6433469.228 ± 0.052 | -6.320 ± 0.076 |
| 220+330, negative mode, 3 wavelet (constrained) | 6433469.109 ± 0.027 | -6.342 ± 0.033 |
| 220+210+221, negative mode, 3 wavelet (constrained) | 6433469.035 ± 0.048 | -6.415 ± 0.052 |
| [220+210+221, negative mode, 3 wavelet](wav3_d210_221.png) | 6433468.958 ± 0.048 | -6.493 ± 0.051 |
| 220+330+210, negative mode, 3 wavelet (constrained) | 6433468.949 ± 0.072 | -6.501 ± 0.074 |
| [220+221, 3 wavelet](wav3_221.png) | 6433468.827 ± 0.050 | -6.721 ± 0.075 |
| [220+330, negative mode, 3 wavelet](wav3_d330.png) | 6433468.729 ± 0.027 | -6.722 ± 0.033 |
| [220+210+221, 3 wavelet](wav3_210_221.png) | 6433468.794 ± 0.043 | -6.754 ± 0.071 |
| [220+330+210, negative mode, 3 wavelet](wav3_d330_210.png) | 6433468.657 ± 0.071 | -6.794 ± 0.074 |
| 220+210+221, 3 wavelet (constrained) | 6433468.694 ± 0.044 | -6.854 ± 0.071 |
| 220+440, 3 wavelet (constrained) | 6433468.673 ± 0.059 | -6.875 ± 0.081 |
| [220+210+320, 3 wavelet](wav3_210_320.png) | 6433468.661 ± 0.051 | -6.887 ± 0.076 |
| [220+440, 3 wavelet](wav3_440.png) | 6433468.565 ± 0.059 | -6.984 ± 0.081 |
| [220+440, negative mode, 3 wavelet](wav3_d440.png) | 6433468.374 ± 0.044 | -7.077 ± 0.048 |
| 220+330+210, 3 wavelet (constrained) | 6433468.378 ± 0.037 | -7.171 ± 0.067 |
| 220+440, negative mode, 3 wavelet (constrained) | 6433468.219 ± 0.044 | -7.232 ± 0.048 |
| [220+330+210, 3 wavelet](wav3_330_210.png) | 6433468.277 ± 0.037 | -7.272 ± 0.067 |
| 220+330, 3 wavelet (constrained) | 6433468.178 ± 0.036 | -7.370 ± 0.066 |
| 220+330+221, 3 wavelet (constrained) | 6433468.178 ± 0.066 | -7.370 ± 0.086 |
| [220+330+210+221, negative mode, 3 wavelet](wav3_d330_210_221.png) | 6433467.790 ± 0.031 | -7.660 ± 0.037 |
| [220+330+221, 3 wavelet](wav3_330_221.png) | 6433467.877 ± 0.065 | -7.671 ± 0.086 |
| [220+330, 3 wavelet](wav3_330.png) | 6433467.841 ± 0.036 | -7.708 ± 0.066 |
| 220+330+221, negative mode, 3 wavelet (constrained) | 6433467.624 ± 0.068 | -7.827 ± 0.070 |
| [220+330+210+221, 3 wavelet](wav3_330_210_221.png) | 6433467.684 ± 0.052 | -7.864 ± 0.076 |
| [220+330+221, negative mode, 3 wavelet](wav3_d330_221.png) | 6433467.479 ± 0.068 | -7.972 ± 0.070 |
| 220+330+210+221, negative mode, 3 wavelet (constrained) | 6433466.502 ± 0.032 | -8.949 ± 0.038 |
| 220+330+210+221, 3 wavelet (constrained) | 6433466.547 ± 0.053 | -9.002 ± 0.077 |

## Combined Bayes factor per mode

The natural-log Bayes factor of each mode (all but the 220) over all the
runs, with every run equally likely a priori:
ln B = logsumexp(ln Z_k) - logsumexp(ln Z_j) + ln N_0 - ln N_lmn, where
the N_lmn runs k contain the mode and the N_0 runs j don't. Only run
directories holding an .hdf file are counted. The unconstrained and
constrained runs are combined separately, from the ln Z in the table
above. Rows are sorted by ln B.

| Mode | Runs | ln B | N_lmn | N_0 |
|---|---|---:|---:|---:|
| 320 | constrained | 0.263 ± 0.029 | 6 | 54 |
| 210 | constrained | 0.077 ± 0.030 | 30 | 30 |
| 210 | unconstrained | -0.098 ± 0.031 | 30 | 30 |
| 320 | unconstrained | -0.173 ± 0.028 | 6 | 54 |
| 440 | unconstrained | -0.462 ± 0.029 | 6 | 54 |
| 221 | unconstrained | -0.859 ± 0.030 | 24 | 36 |
| 221 | constrained | -0.926 ± 0.029 | 24 | 36 |
| 440 | constrained | -0.927 ± 0.028 | 6 | 54 |
| 330 | constrained | -1.649 ± 0.025 | 24 | 36 |
| 330 | unconstrained | -1.773 ± 0.024 | 24 | 36 |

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
