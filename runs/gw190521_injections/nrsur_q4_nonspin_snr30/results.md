# Ringdown mode comparison

## Combined posterior from all runs

![Combined posterior from all runs](combined_common.png)

## Combined posterior from all cut runs

From the posterior_cut.hdf files, each run weighted by its corrected
evidence.

![Combined posterior from all cut runs](combined_common_cut.png)

## Combined Bayes factor per mode

The natural-log Bayes factor of each mode over all the runs: $`\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}`$, where the $`N_{lmn}`$ runs $`k`$ contain the mode and the $`N_0`$ runs $`j`$ don't. Rows are sorted by $`\log \mathcal{B}`$.

| Mode | ln B | N_lmn | N_0 |
|---|---:|---:|---:|
| 330 (constrained) | 7.082 ± 0.054 | 48 | 48 |
| 330 (unconstrained) | 2.735 ± 0.056 | 48 | 48 |
| 210 (constrained) | 1.678 ± 0.051 | 48 | 48 |
| 210 (unconstrained) | 1.419 ± 0.045 | 48 | 48 |
| 320 (unconstrained) | -0.337 ± 0.056 | 8 | 88 |
| 221 (unconstrained) | -0.349 ± 0.051 | 32 | 64 |
| 221 (constrained) | -0.469 ± 0.061 | 32 | 64 |
| 440 (unconstrained) | -2.585 ± 0.045 | 24 | 72 |
| 440 (constrained) | -3.391 ± 0.081 | 24 | 72 |
| 320 (constrained) | -4.684 ± 0.054 | 8 | 88 |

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
| 220+330+210, 3 wavelet (constrained) | 6433404.675 ± 0.075 | 110.861 ± 0.095 |
| 220+330+210, 2 wavelet (constrained) | 6433403.700 ± 0.076 | 109.886 ± 0.096 |
| [220+330+210, 3 wavelet](wav3_330_210.png) | 6433403.591 ± 0.074 | 109.777 ± 0.095 |
| [220+330+210, 2 wavelet](wav2_330_210.png) | 6433403.172 ± 0.076 | 109.358 ± 0.096 |
| 220+330+210+221, negative mode, 2 wavelet (constrained) | 6433403.369 ± 0.081 | 109.127 ± 0.099 |
| 220+330+210+221, 2 wavelet (constrained) | 6433402.629 ± 0.065 | 108.815 ± 0.088 |
| [220+330+210+221, negative mode, 2 wavelet](wav2_d330_210_221.png) | 6433402.586 ± 0.080 | 108.344 ± 0.099 |
| 220+330, 2 wavelet (constrained) | 6433402.094 ± 0.083 | 108.280 ± 0.102 |
| [220+330+210+221, 2 wavelet](wav2_330_210_221.png) | 6433402.081 ± 0.065 | 108.267 ± 0.088 |
| 220+330+210, negative mode, 3 wavelet (constrained) | 6433402.145 ± 0.081 | 107.903 ± 0.099 |
| 220+330+221, 2 wavelet (constrained) | 6433401.700 ± 0.078 | 107.886 ± 0.098 |
| [220+330, 2 wavelet](wav2_330.png) | 6433401.590 ± 0.083 | 107.776 ± 0.102 |
| 220+330+210+221, negative mode, 3 wavelet (constrained) | 6433401.987 ± 0.066 | 107.745 ± 0.087 |
| 220+330, negative mode, 4 wavelet (constrained) | 6433401.974 ± 0.091 | 107.733 ± 0.108 |
| [220+210+320, negative mode, 2 wavelet](wav2_d210_320.png) | 6433401.960 ± 0.053 | 107.719 ± 0.078 |
| 220+330, negative mode, 2 wavelet (constrained) | 6433401.924 ± 0.056 | 107.683 ± 0.080 |
| 220+330, negative mode, 3 wavelet (constrained) | 6433401.844 ± 0.075 | 107.602 ± 0.094 |
| 220+330+210+221, 3 wavelet (constrained) | 6433401.254 ± 0.054 | 107.440 ± 0.080 |
| [220+330+210+221, 3 wavelet](wav3_330_210_221.png) | 6433401.228 ± 0.053 | 107.414 ± 0.080 |
| [220+330, negative mode, 4 wavelet](wav4_d330.png) | 6433401.628 ± 0.091 | 107.387 ± 0.108 |
| 220+330+210, negative mode, 2 wavelet (constrained) | 6433401.620 ± 0.064 | 107.378 ± 0.086 |
| [220+330+221, 2 wavelet](wav2_330_221.png) | 6433401.192 ± 0.078 | 107.377 ± 0.098 |
| [220+330, negative mode, 2 wavelet](wav2_d330.png) | 6433401.422 ± 0.056 | 107.180 ± 0.080 |
| [220+330+210+221, negative mode, 3 wavelet](wav3_d330_210_221.png) | 6433401.400 ± 0.066 | 107.159 ± 0.087 |
| [220+330, negative mode, 3 wavelet](wav3_d330.png) | 6433401.365 ± 0.074 | 107.124 ± 0.094 |
| [220+330+210, negative mode, 3 wavelet](wav3_d330_210.png) | 6433401.286 ± 0.081 | 107.045 ± 0.099 |
| 220+330+210, negative mode, 4 wavelet (constrained) | 6433401.129 ± 0.070 | 106.888 ± 0.090 |
| 220+330, 4 wavelet (constrained) | 6433400.493 ± 0.074 | 106.679 ± 0.095 |
| 220+330+440, negative mode, 3 wavelet (constrained) | 6433400.812 ± 0.093 | 106.570 ± 0.109 |
| [220+330, 4 wavelet](wav4_330.png) | 6433400.003 ± 0.074 | 106.189 ± 0.095 |
| 220+330, 3 wavelet (constrained) | 6433399.898 ± 0.061 | 106.084 ± 0.085 |
| [220+330+210, negative mode, 2 wavelet](wav2_d330_210.png) | 6433400.311 ± 0.063 | 106.069 ± 0.085 |
| 220+330+210+221, 4 wavelet (constrained) | 6433399.543 ± 0.067 | 105.729 ± 0.089 |
| 220+330+440, negative mode, 3 wavelet | 6433399.919 ± 0.092 | 105.678 ± 0.109 |
| 220+330+210+440, negative mode, 2 wavelet | 6433399.831 ± 0.058 | 105.590 ± 0.082 |
| [220+330, 3 wavelet](wav3_330.png) | 6433399.397 ± 0.061 | 105.583 ± 0.085 |
| 220+330+221, negative mode, 3 wavelet (constrained) | 6433399.795 ± 0.055 | 105.553 ± 0.080 |
| [220+330+210+440, 2 wavelet](wav2_330_210_440.png) | 6433399.333 ± 0.079 | 105.519 ± 0.099 |
| 220+330+210+440, negative mode, 4 wavelet | 6433399.711 ± 0.053 | 105.469 ± 0.078 |
| [220+330+210, negative mode, 4 wavelet](wav4_d330_210.png) | 6433399.613 ± 0.070 | 105.372 ± 0.090 |
| [220+330+221, negative mode, 4 wavelet](wav4_d330_221.png) | 6433399.408 ± 0.071 | 105.167 ± 0.092 |
| 220+330+221, 4 wavelet (constrained) | 6433398.980 ± 0.054 | 105.166 ± 0.080 |
| [220+330+221, negative mode, 3 wavelet](wav3_d330_221.png) | 6433399.289 ± 0.055 | 105.048 ± 0.080 |
| 220+330+221, negative mode, 4 wavelet (constrained) | 6433399.284 ± 0.071 | 105.043 ± 0.092 |
| [220+210+320, negative mode, 4 wavelet](wav4_d210_320.png) | 6433399.226 ± 0.025 | 104.984 ± 0.062 |
| [220+330+210+221, 4 wavelet](wav4_330_210_221.png) | 6433398.768 ± 0.066 | 104.954 ± 0.089 |
| 220+330+221, negative mode, 2 wavelet (constrained) | 6433398.993 ± 0.082 | 104.752 ± 0.100 |
| 220+330+210+440, 2 wavelet (constrained) | 6433398.507 ± 0.080 | 104.692 ± 0.100 |
| [220+330+221, 4 wavelet](wav4_330_221.png) | 6433398.473 ± 0.054 | 104.659 ± 0.080 |
| 220+330+210, 4 wavelet (constrained) | 6433398.299 ± 0.074 | 104.485 ± 0.095 |
| [220+210+320, negative mode, 3 wavelet](wav3_d210_320.png) | 6433398.718 ± 0.093 | 104.477 ± 0.109 |
| [220+330+221, negative mode, 2 wavelet](wav2_d330_221.png) | 6433398.561 ± 0.082 | 104.319 ± 0.100 |
| 220+330+210+221, negative mode, 4 wavelet (constrained) | 6433398.273 ± 0.090 | 104.031 ± 0.106 |
| 220+330+210+440, negative mode, 2 wavelet (constrained) | 6433398.251 ± 0.059 | 104.010 ± 0.082 |
| 220+330+221, 3 wavelet (constrained) | 6433397.804 ± 0.082 | 103.990 ± 0.101 |
| [220+330+210+221, negative mode, 4 wavelet](wav4_d330_210_221.png) | 6433398.175 ± 0.089 | 103.934 ± 0.106 |
| 220+210+320, negative mode, 2 wavelet (constrained) | 6433398.134 ± 0.056 | 103.892 ± 0.080 |
| [220+210+320, 3 wavelet](wav3_210_320.png) | 6433397.492 ± 0.057 | 103.678 ± 0.083 |
| 220+330+440, 2 wavelet (constrained) | 6433397.476 ± 0.078 | 103.662 ± 0.098 |
| [220+330+210, 4 wavelet](wav4_330_210.png) | 6433397.317 ± 0.074 | 103.503 ± 0.095 |
| [220+330+221, 3 wavelet](wav3_330_221.png) | 6433397.299 ± 0.082 | 103.485 ± 0.101 |
| [220+330+210+440, 3 wavelet](wav3_330_210_440.png) | 6433397.026 ± 0.076 | 103.212 ± 0.097 |
| 220+330+210+440, negative mode, 4 wavelet (constrained) | 6433397.272 ± 0.054 | 103.031 ± 0.079 |
| [220+330+440, 2 wavelet](wav2_330_440.png) | 6433396.706 ± 0.078 | 102.892 ± 0.098 |
| 220+330+210+440, 3 wavelet (constrained) | 6433396.681 ± 0.077 | 102.867 ± 0.097 |
| [220+210+320, 2 wavelet](wav2_210_320.png) | 6433396.619 ± 0.082 | 102.805 ± 0.102 |
| 220+330+210+440, negative mode, 3 wavelet | 6433397.026 ± 0.073 | 102.784 ± 0.093 |
| 220+210+320, 2 wavelet (constrained) | 6433396.454 ± 0.083 | 102.640 ± 0.102 |
| 220+210+320, negative mode, 4 wavelet (constrained) | 6433396.590 ± 0.027 | 102.349 ± 0.063 |
| 220+330+440, negative mode, 4 wavelet (constrained) | 6433396.551 ± 0.062 | 102.310 ± 0.085 |
| [220+330+440, negative mode, 4 wavelet](wav4_d330_440.png) | 6433396.023 ± 0.062 | 101.781 ± 0.085 |
| 220+330+440, 4 wavelet (constrained) | 6433395.487 ± 0.075 | 101.673 ± 0.096 |
| [220+330+210+440, 4 wavelet](wav4_330_210_440.png) | 6433395.301 ± 0.082 | 101.486 ± 0.101 |
| [220+210+320, 4 wavelet](wav4_210_320.png) | 6433395.283 ± 0.075 | 101.469 ± 0.095 |
| 220+330+440, negative mode, 2 wavelet (constrained) | 6433395.443 ± 0.074 | 101.201 ± 0.094 |
| 220+330+210+440, 4 wavelet (constrained) | 6433394.970 ± 0.082 | 101.156 ± 0.101 |
| [220+330+440, 4 wavelet](wav4_330_440.png) | 6433394.475 ± 0.075 | 100.661 ± 0.095 |
| [220+330+440, negative mode, 2 wavelet](wav2_d330_440.png) | 6433394.554 ± 0.074 | 100.312 ± 0.094 |
| 220+330+210+440, negative mode, 3 wavelet (constrained) | 6433394.063 ± 0.074 | 99.821 ± 0.094 |
| 220+210+320, negative mode, 3 wavelet (constrained) | 6433393.874 ± 0.097 | 99.632 ± 0.112 |
| 220+330+440, 3 wavelet (constrained) | 6433392.578 ± 0.065 | 98.764 ± 0.088 |
| [220+330+210+440, negative mode](wav1_d330_210_440.png) | 6433392.403 ± 0.065 | 98.161 ± 0.087 |
| [220+330+440, 3 wavelet](wav3_330_440.png) | 6433391.560 ± 0.065 | 97.746 ± 0.088 |
| [220+210+221, 3 wavelet](wav3_210_221.png) | 6433391.016 ± 0.054 | 97.201 ± 0.080 |
| 220+210+320, 3 wavelet (constrained) | 6433390.885 ± 0.084 | 97.071 ± 0.103 |
| 220+210+320, 4 wavelet (constrained) | 6433390.844 ± 0.078 | 97.030 ± 0.098 |
| [220+330+210](wav1_330_210.png) | 6433389.084 ± 0.055 | 95.270 ± 0.081 |
| [220+330+210+221](wav1_330_210_221.png) | 6433388.876 ± 0.058 | 95.062 ± 0.083 |
| [220+330+210, negative mode](wav1_d330_210.png) | 6433389.238 ± 0.058 | 94.997 ± 0.082 |
| [220+210+221, negative mode, 2 wavelet](wav2_d210_221.png) | 6433389.158 ± 0.091 | 94.916 ± 0.107 |
| 220+330+210+221 (constrained) | 6433388.710 ± 0.059 | 94.895 ± 0.084 |
| 220+330+210+440, negative mode (constrained) | 6433388.786 ± 0.068 | 94.545 ± 0.089 |
| [220+330+210+221, negative mode](wav1_d330_210_221.png) | 6433388.780 ± 0.084 | 94.539 ± 0.102 |
| 220+330+210+221, negative mode (constrained) | 6433388.695 ± 0.084 | 94.453 ± 0.102 |
| [220+210+221, negative mode, 3 wavelet](wav3_d210_221.png) | 6433388.437 ± 0.075 | 94.195 ± 0.094 |
| 220+330+210, negative mode (constrained) | 6433387.339 ± 0.059 | 93.098 ± 0.082 |
| [220+330+210+440](wav1_330_210_440.png) | 6433386.802 ± 0.071 | 92.988 ± 0.092 |
| 220+210+221, 3 wavelet (constrained) | 6433386.687 ± 0.056 | 92.873 ± 0.082 |
| [220+210+221, negative mode, 4 wavelet](wav4_d210_221.png) | 6433386.933 ± 0.091 | 92.691 ± 0.108 |
| [220+210+221, 2 wavelet](wav2_210_221.png) | 6433386.260 ± 0.085 | 92.446 ± 0.104 |
| 220+210+221, negative mode, 2 wavelet (constrained) | 6433386.184 ± 0.091 | 91.943 ± 0.108 |
| 220+210+221, 2 wavelet (constrained) | 6433383.475 ± 0.086 | 89.661 ± 0.104 |
| [220+210+221, 4 wavelet](wav4_210_221.png) | 6433383.337 ± 0.072 | 89.523 ± 0.093 |
| 220+210+221, negative mode, 3 wavelet (constrained) | 6433383.553 ± 0.077 | 89.311 ± 0.096 |
| 220+330+210 (constrained) | 6433383.088 ± 0.074 | 89.274 ± 0.095 |
| 220+330+221 (constrained) | 6433382.711 ± 0.053 | 88.897 ± 0.080 |
| 220+330+221, negative mode (constrained) | 6433382.980 ± 0.078 | 88.738 ± 0.097 |
| [220+221, 3 wavelet](wav3_221.png) | 6433382.252 ± 0.081 | 88.438 ± 0.100 |
| [220+330+221](wav1_330_221.png) | 6433382.233 ± 0.053 | 88.419 ± 0.080 |
| [220+330+221, negative mode](wav1_d330_221.png) | 6433382.630 ± 0.078 | 88.389 ± 0.097 |
| 220+210+221, negative mode, 4 wavelet (constrained) | 6433382.369 ± 0.093 | 88.127 ± 0.109 |
| [220+210+320, negative mode](wav1_d210_320.png) | 6433382.300 ± 0.071 | 88.058 ± 0.091 |
| 220+330+210+440 (constrained) | 6433381.132 ± 0.088 | 87.318 ± 0.106 |
| [220+221, negative mode, 4 wavelet](wav4_d221.png) | 6433381.372 ± 0.080 | 87.130 ± 0.099 |
| [220+221, negative mode, 3 wavelet](wav3_d221.png) | 6433381.082 ± 0.084 | 86.840 ± 0.102 |
| [220+221, negative mode, 2 wavelet](wav2_d221.png) | 6433380.214 ± 0.074 | 85.973 ± 0.094 |
| 220+210+221, 4 wavelet (constrained) | 6433379.503 ± 0.073 | 85.689 ± 0.094 |
| [220+210+320](wav1_210_320.png) | 6433377.321 ± 0.051 | 83.507 ± 0.078 |
| 220+210+320, negative mode (constrained) | 6433376.980 ± 0.079 | 82.738 ± 0.097 |
| [220+221, 2 wavelet](wav2_221.png) | 6433376.365 ± 0.071 | 82.551 ± 0.093 |
| [220, negative mode, 3 wavelet](wav3_d220.png) | 6433374.855 ± 0.090 | 80.614 ± 0.106 |
| [220+210, negative mode, 2 wavelet](wav2_d210.png) | 6433370.696 ± 0.072 | 76.454 ± 0.092 |
| 220+330+440 (constrained) | 6433370.062 ± 0.075 | 76.248 ± 0.096 |
| [220+330+440](wav1_330_440.png) | 6433369.538 ± 0.075 | 75.724 ± 0.096 |
| [220+210, negative mode, 3 wavelet](wav3_d210.png) | 6433369.615 ± 0.085 | 75.374 ± 0.103 |
| [220+221, 4 wavelet](wav4_221.png) | 6433368.930 ± 0.066 | 75.116 ± 0.089 |
| [220, 3 wavelet](wav3_220.png) | 6433368.455 ± 0.085 | 74.641 ± 0.104 |
| 220+330+440, negative mode (constrained) | 6433368.614 ± 0.068 | 74.372 ± 0.089 |
| [220+210, negative mode, 4 wavelet](wav4_d210.png) | 6433368.059 ± 0.053 | 73.818 ± 0.078 |
| [220+330+440, negative mode](wav1_d330_440.png) | 6433367.653 ± 0.068 | 73.412 ± 0.089 |
| 220+330 (constrained) | 6433367.003 ± 0.055 | 73.189 ± 0.081 |
| [220+440, negative mode, 4 wavelet](wav4_d440.png) | 6433367.321 ± 0.087 | 73.080 ± 0.104 |
| [220+330](wav1_330.png) | 6433366.526 ± 0.055 | 72.712 ± 0.081 |
| 220+330, negative mode (constrained) | 6433366.786 ± 0.053 | 72.544 ± 0.078 |
| 220+210, negative mode, 2 wavelet (constrained) | 6433366.390 ± 0.073 | 72.149 ± 0.093 |
| [220+330, negative mode](wav1_d330.png) | 6433366.386 ± 0.053 | 72.144 ± 0.078 |
| [220+210, 4 wavelet](wav4_210.png) | 6433365.571 ± 0.087 | 71.757 ± 0.106 |
| 220+440, negative mode, 4 wavelet (constrained) | 6433365.532 ± 0.087 | 71.291 ± 0.104 |
| [220+210, 2 wavelet](wav2_210.png) | 6433364.804 ± 0.074 | 70.990 ± 0.095 |
| 220+440, 3 wavelet (constrained) | 6433363.840 ± 0.069 | 70.026 ± 0.091 |
| [220+440, 3 wavelet](wav3_440.png) | 6433363.332 ± 0.069 | 69.518 ± 0.091 |
| [220, negative mode, 4 wavelet](wav4_d220.png) | 6433363.652 ± 0.086 | 69.411 ± 0.103 |
| 220+210, negative mode, 3 wavelet (constrained) | 6433363.204 ± 0.094 | 68.963 ± 0.110 |
| [220, 4 wavelet](wav4_220.png) | 6433362.211 ± 0.068 | 68.397 ± 0.091 |
| [220+210, 3 wavelet](wav3_210.png) | 6433362.145 ± 0.064 | 68.331 ± 0.087 |
| 220+440, negative mode, 2 wavelet (constrained) | 6433361.778 ± 0.070 | 67.536 ± 0.091 |
| 220+440, negative mode, 3 wavelet (constrained) | 6433361.767 ± 0.075 | 67.526 ± 0.094 |
| 220+440, 2 wavelet (constrained) | 6433361.159 ± 0.072 | 67.345 ± 0.093 |
| [220+440, negative mode, 3 wavelet](wav3_d440.png) | 6433361.332 ± 0.075 | 67.090 ± 0.094 |
| [220+440, 2 wavelet](wav2_440.png) | 6433360.889 ± 0.072 | 67.075 ± 0.093 |
| [220+440, negative mode, 2 wavelet](wav2_d440.png) | 6433361.302 ± 0.070 | 67.061 ± 0.091 |
| 220+440, 4 wavelet (constrained) | 6433359.599 ± 0.080 | 65.785 ± 0.100 |
| [220+440, 4 wavelet](wav4_440.png) | 6433359.098 ± 0.080 | 65.284 ± 0.100 |
| [220, negative mode, 2 wavelet](wav2_d220.png) | 6433353.647 ± 0.081 | 59.405 ± 0.099 |
| 220+210, 3 wavelet (constrained) | 6433352.148 ± 0.251 | 58.334 ± 0.258 |
| [220, 2 wavelet](wav2_220.png) | 6433350.413 ± 0.092 | 56.599 ± 0.110 |
| [220+210+221, negative mode](wav1_d210_221.png) | 6433335.476 ± 0.075 | 41.234 ± 0.094 |
| [220+210, negative mode](wav1_d210.png) | 6433333.446 ± 0.062 | 39.204 ± 0.084 |
| [220+210+221](wav1_210_221.png) | 6433332.802 ± 0.074 | 38.988 ± 0.095 |
| [220+210](wav1_210.png) | 6433330.698 ± 0.071 | 36.884 ± 0.093 |
| 220+440 (constrained) | 6433330.596 ± 0.048 | 36.782 ± 0.077 |
| 220+440, negative mode (constrained) | 6433330.983 ± 0.087 | 36.741 ± 0.104 |
| [220+440](wav1_440.png) | 6433330.275 ± 0.048 | 36.461 ± 0.077 |
| 220+210+221, negative mode (constrained) | 6433330.618 ± 0.078 | 36.376 ± 0.096 |
| [220+440, negative mode](wav1_d440.png) | 6433330.517 ± 0.087 | 36.276 ± 0.104 |
| 220+210, negative mode (constrained) | 6433330.360 ± 0.062 | 36.118 ± 0.085 |
| 220+210+221 (constrained) | 6433324.014 ± 0.165 | 30.200 ± 0.175 |
| [220+221](wav1_221.png) | 6433317.978 ± 0.078 | 24.164 ± 0.098 |
| [220+221, negative mode](wav1_d221.png) | 6433313.380 ± 0.015 | 19.138 ± 0.059 |
| [220](wav1_220.png) | 6433293.814 ± 0.059 | 0 (reference) |
| [220, negative mode](wav1_d220.png) | 6433294.242 ± 0.057 | 0 (reference) |

### Skipped runs

- constrained: qnm220_210-1wavelet: posterior_cut.hdf not found
- constrained: qnm220_210-2wavelet: posterior_cut.hdf not found
- constrained: qnm220_210-4wavelet: posterior_cut.hdf not found
- constrained: qnm220_210_320-1wavelet: posterior_cut.hdf not found
- constrained: qnmd220_210-4wavelet: posterior_cut.hdf not found
