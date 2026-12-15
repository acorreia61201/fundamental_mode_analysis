# Ringdown mode comparison

## Combined posterior from all runs

![Combined posterior from all runs](combined_common.png)

## Combined posterior from all cut runs

From the posterior_cut.hdf files, each run weighted by its corrected
evidence.

![Combined posterior from all cut runs](combined_common_cut.png)

## Combined Bayes factor per mode

The natural-log Bayes factor of each mode over all the runs: $\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}$, where the $N_{lmn}$ runs $k$ contain the mode and the $N_0$ runs $j$ don't. Rows are sorted by $\log \mathcal{B}$.

| Mode | ln B | N_lmn | N_0 |
|---|---:|---:|---:|
| 320 (constrained) | 0.224 ± 0.020 | 8 | 88 |
| 320 (unconstrained) | 0.108 ± 0.019 | 8 | 88 |
| 210 (constrained) | -0.036 ± 0.012 | 48 | 48 |
| 210 (unconstrained) | -0.181 ± 0.011 | 48 | 48 |
| 221 (unconstrained) | -0.409 ± 0.012 | 32 | 64 |
| 330 (constrained) | -0.428 ± 0.013 | 48 | 48 |
| 440 (constrained) | -0.468 ± 0.016 | 24 | 72 |
| 221 (constrained) | -0.584 ± 0.012 | 32 | 64 |
| 330 (unconstrained) | -0.620 ± 0.013 | 48 | 48 |
| 440 (unconstrained) | -0.683 ± 0.016 | 24 | 72 |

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
| [220](wav1_220.png) | 6433485.100 ± 0.015 | 0 (reference) |
| [220, negative mode](wav1_d220.png) | 6433485.172 ± 0.011 | 0 (reference) |
| 220+210 (constrained) | 6433485.039 ± 0.030 | -0.061 ± 0.034 |
| 220+210, negative mode (constrained) | 6433485.038 ± 0.010 | -0.134 ± 0.015 |
| 220+330+210, negative mode (constrained) | 6433484.936 ± 0.042 | -0.235 ± 0.043 |
| [220+221, negative mode](wav1_d221.png) | 6433484.920 ± 0.012 | -0.251 ± 0.016 |
| 220+330 (constrained) | 6433484.816 ± 0.051 | -0.284 ± 0.053 |
| 220+330+210 (constrained) | 6433484.761 ± 0.028 | -0.339 ± 0.032 |
| [220+210](wav1_210.png) | 6433484.742 ± 0.030 | -0.359 ± 0.034 |
| 220+210+320 (constrained) | 6433484.725 ± 0.020 | -0.375 ± 0.025 |
| [220+210, negative mode](wav1_d210.png) | 6433484.791 ± 0.009 | -0.380 ± 0.014 |
| 220+210+320, negative mode (constrained) | 6433484.774 ± 0.036 | -0.397 ± 0.037 |
| 220+330, negative mode (constrained) | 6433484.766 ± 0.033 | -0.405 ± 0.034 |
| [220+330](wav1_330.png) | 6433484.535 ± 0.051 | -0.566 ± 0.053 |
| [220+210+320](wav1_210_320.png) | 6433484.443 ± 0.018 | -0.658 ± 0.024 |
| 220+440 (constrained) | 6433484.421 ± 0.040 | -0.680 ± 0.043 |
| [220+330, negative mode](wav1_d330.png) | 6433484.492 ± 0.033 | -0.680 ± 0.034 |
| [220+330+210](wav1_330_210.png) | 6433484.406 ± 0.027 | -0.694 ± 0.031 |
| [220+330+210, negative mode](wav1_d330_210.png) | 6433484.465 ± 0.041 | -0.707 ± 0.043 |
| 220+440, negative mode (constrained) | 6433484.418 ± 0.030 | -0.754 ± 0.032 |
| [220+210+320, negative mode](wav1_d210_320.png) | 6433484.401 ± 0.035 | -0.771 ± 0.037 |
| [220+221](wav1_221.png) | 6433484.070 ± 0.067 | -1.031 ± 0.068 |
| 220+210+221 (constrained) | 6433484.068 ± 0.021 | -1.032 ± 0.026 |
| [220+440](wav1_440.png) | 6433484.067 ± 0.040 | -1.033 ± 0.043 |
| 220+330+440, negative mode (constrained) | 6433484.106 ± 0.048 | -1.065 ± 0.049 |
| [220+440, negative mode](wav1_d440.png) | 6433484.086 ± 0.030 | -1.086 ± 0.032 |
| [220+210+221](wav1_210_221.png) | 6433483.997 ± 0.021 | -1.103 ± 0.026 |
| 220+210+221, negative mode (constrained) | 6433484.052 ± 0.013 | -1.120 ± 0.017 |
| 220+330+210+440, negative mode (constrained) | 6433484.042 ± 0.050 | -1.130 ± 0.052 |
| 220+330+440 (constrained) | 6433483.969 ± 0.025 | -1.131 ± 0.029 |
| 220+330+210+440 (constrained) | 6433483.969 ± 0.039 | -1.132 ± 0.042 |
| [220+210+221, negative mode](wav1_d210_221.png) | 6433483.976 ± 0.012 | -1.196 ± 0.017 |
| 220+330+221 (constrained) | 6433483.800 ± 0.028 | -1.301 ± 0.032 |
| 220+330+210+221 (constrained) | 6433483.733 ± 0.016 | -1.367 ± 0.022 |
| 220+330+210+221, negative mode (constrained) | 6433483.781 ± 0.024 | -1.391 ± 0.026 |
| 220+330+221, negative mode (constrained) | 6433483.772 ± 0.043 | -1.400 ± 0.045 |
| [220+330+221](wav1_330_221.png) | 6433483.584 ± 0.028 | -1.516 ± 0.032 |
| [220+330+210+440](wav1_330_210_440.png) | 6433483.569 ± 0.038 | -1.531 ± 0.041 |
| [220+330+440, negative mode](wav1_d330_440.png) | 6433483.627 ± 0.048 | -1.545 ± 0.049 |
| [220+330+210+221, negative mode](wav1_d330_210_221.png) | 6433483.595 ± 0.023 | -1.576 ± 0.025 |
| [220+330+210+440, negative mode](wav1_d330_210_440.png) | 6433483.578 ± 0.049 | -1.593 ± 0.051 |
| [220+330+210+221](wav1_330_210_221.png) | 6433483.502 ± 0.014 | -1.598 ± 0.020 |
| [220+330+440](wav1_330_440.png) | 6433483.486 ± 0.025 | -1.614 ± 0.029 |
| [220+330+221, negative mode](wav1_d330_221.png) | 6433483.541 ± 0.043 | -1.630 ± 0.045 |
| [220, 2 wavelet](wav2_220.png) | 6433482.888 ± 0.046 | -2.212 ± 0.048 |
| [220, negative mode, 2 wavelet](wav2_d220.png) | 6433482.854 ± 0.038 | -2.318 ± 0.039 |
| 220+210, 2 wavelet (constrained) | 6433482.728 ± 0.055 | -2.372 ± 0.057 |
| 220+210, negative mode, 2 wavelet (constrained) | 6433482.595 ± 0.031 | -2.577 ± 0.033 |
| [220+221, negative mode, 2 wavelet](wav2_d221.png) | 6433482.590 ± 0.055 | -2.582 ± 0.056 |
| 220+330+210, negative mode, 2 wavelet (constrained) | 6433482.553 ± 0.063 | -2.619 ± 0.064 |
| [220+210, 2 wavelet](wav2_210.png) | 6433482.466 ± 0.054 | -2.634 ± 0.056 |
| 220+210+320, 2 wavelet (constrained) | 6433482.380 ± 0.052 | -2.720 ± 0.054 |
| 220+330, 2 wavelet (constrained) | 6433482.287 ± 0.053 | -2.813 ± 0.055 |
| 220+210+320, negative mode, 2 wavelet (constrained) | 6433482.330 ± 0.044 | -2.841 ± 0.046 |
| [220+210, negative mode, 2 wavelet](wav2_d210.png) | 6433482.306 ± 0.031 | -2.866 ± 0.033 |
| 220+330, negative mode, 2 wavelet (constrained) | 6433482.271 ± 0.037 | -2.901 ± 0.039 |
| 220+330+210, 2 wavelet (constrained) | 6433482.194 ± 0.059 | -2.906 ± 0.061 |
| 220+440, 2 wavelet (constrained) | 6433482.113 ± 0.066 | -2.987 ± 0.068 |
| [220+210+320, 2 wavelet](wav2_210_320.png) | 6433482.027 ± 0.052 | -3.074 ± 0.054 |
| [220+330+210, negative mode, 2 wavelet](wav2_d330_210.png) | 6433482.069 ± 0.062 | -3.102 ± 0.063 |
| 220+440, negative mode, 2 wavelet (constrained) | 6433482.067 ± 0.055 | -3.105 ± 0.056 |
| [220+221, 2 wavelet](wav2_221.png) | 6433481.986 ± 0.042 | -3.114 ± 0.045 |
| [220+330, 2 wavelet](wav2_330.png) | 6433481.971 ± 0.053 | -3.130 ± 0.055 |
| [220+330, negative mode, 2 wavelet](wav2_d330.png) | 6433481.962 ± 0.037 | -3.209 ± 0.039 |
| 220+210+221, 2 wavelet (constrained) | 6433481.888 ± 0.032 | -3.212 ± 0.035 |
| [220+210+320, negative mode, 2 wavelet](wav2_d210_320.png) | 6433481.948 ± 0.044 | -3.224 ± 0.045 |
| [220+330+210, 2 wavelet](wav2_330_210.png) | 6433481.850 ± 0.059 | -3.250 ± 0.061 |
| [220+440, 2 wavelet](wav2_440.png) | 6433481.816 ± 0.066 | -3.284 ± 0.068 |
| [220+210+221, 2 wavelet](wav2_210_221.png) | 6433481.814 ± 0.031 | -3.286 ± 0.035 |
| 220+210+221, negative mode, 2 wavelet (constrained) | 6433481.880 ± 0.063 | -3.291 ± 0.064 |
| 220+330+210+440, negative mode, 2 wavelet (constrained) | 6433481.874 ± 0.027 | -3.298 ± 0.029 |
| [220+210+221, negative mode, 2 wavelet](wav2_d210_221.png) | 6433481.727 ± 0.063 | -3.444 ± 0.064 |
| [220+440, negative mode, 2 wavelet](wav2_d440.png) | 6433481.680 ± 0.055 | -3.492 ± 0.056 |
| 220+330+440, negative mode, 2 wavelet (constrained) | 6433481.666 ± 0.051 | -3.506 ± 0.053 |
| 220+330+440, 2 wavelet (constrained) | 6433481.543 ± 0.033 | -3.557 ± 0.036 |
| 220+330+221, negative mode, 2 wavelet (constrained) | 6433481.593 ± 0.044 | -3.578 ± 0.046 |
| 220+330+221, 2 wavelet (constrained) | 6433481.516 ± 0.029 | -3.584 ± 0.032 |
| 220+330+210+221, 2 wavelet (constrained) | 6433481.511 ± 0.024 | -3.589 ± 0.029 |
| 220+330+210+440, 2 wavelet (constrained) | 6433481.453 ± 0.046 | -3.647 ± 0.048 |
| 220+330+210+221, negative mode, 2 wavelet (constrained) | 6433481.486 ± 0.026 | -3.686 ± 0.028 |
| [220+330+221, 2 wavelet](wav2_330_221.png) | 6433481.325 ± 0.028 | -3.775 ± 0.032 |
| [220+330+210+221, 2 wavelet](wav2_330_210_221.png) | 6433481.251 ± 0.023 | -3.849 ± 0.028 |
| [220+330+221, negative mode, 2 wavelet](wav2_d330_221.png) | 6433481.315 ± 0.044 | -3.856 ± 0.046 |
| [220+330+210+440, negative mode, 2 wavelet](wav2_d330_210_440.png) | 6433481.278 ± 0.026 | -3.894 ± 0.028 |
| [220+330+210+221, negative mode, 2 wavelet](wav2_d330_210_221.png) | 6433481.266 ± 0.025 | -3.905 ± 0.027 |
| [220+330+440, negative mode, 2 wavelet](wav2_d330_440.png) | 6433481.239 ± 0.051 | -3.932 ± 0.052 |
| [220+330+210+440, 2 wavelet](wav2_330_210_440.png) | 6433481.112 ± 0.045 | -3.989 ± 0.047 |
| [220+330+440, 2 wavelet](wav2_330_440.png) | 6433481.099 ± 0.032 | -4.001 ± 0.036 |
| [220, 3 wavelet](wav3_220.png) | 6433480.466 ± 0.024 | -4.634 ± 0.028 |
| [220, negative mode, 3 wavelet](wav3_d220.png) | 6433480.477 ± 0.012 | -4.695 ± 0.016 |
| 220+210, negative mode, 3 wavelet (constrained) | 6433480.435 ± 0.040 | -4.737 ± 0.041 |
| 220+210, 3 wavelet (constrained) | 6433480.287 ± 0.055 | -4.813 ± 0.057 |
| [220+221, negative mode, 3 wavelet](wav3_d221.png) | 6433480.253 ± 0.036 | -4.918 ± 0.038 |
| [220+210, negative mode, 3 wavelet](wav3_d210.png) | 6433480.125 ± 0.039 | -5.047 ± 0.041 |
| [220+210, 3 wavelet](wav3_210.png) | 6433480.001 ± 0.054 | -5.099 ± 0.057 |
| 220+210+320, 3 wavelet (constrained) | 6433479.895 ± 0.066 | -5.205 ± 0.068 |
| 220+330+210, 3 wavelet (constrained) | 6433479.895 ± 0.047 | -5.205 ± 0.049 |
| 220+330, negative mode, 3 wavelet (constrained) | 6433479.957 ± 0.012 | -5.214 ± 0.016 |
| 220+330, 3 wavelet (constrained) | 6433479.861 ± 0.065 | -5.239 ± 0.067 |
| 220+210+320, negative mode, 3 wavelet (constrained) | 6433479.801 ± 0.047 | -5.371 ± 0.048 |
| 220+330+210, negative mode, 3 wavelet (constrained) | 6433479.789 ± 0.066 | -5.382 ± 0.067 |
| 220+210+221, 3 wavelet (constrained) | 6433479.671 ± 0.036 | -5.430 ± 0.039 |
| [220+330, negative mode, 3 wavelet](wav3_d330.png) | 6433479.669 ± 0.012 | -5.503 ± 0.016 |
| 220+210+221, negative mode, 3 wavelet (constrained) | 6433479.643 ± 0.048 | -5.528 ± 0.049 |
| 220+440, 3 wavelet (constrained) | 6433479.571 ± 0.068 | -5.530 ± 0.070 |
| [220+330, 3 wavelet](wav3_330.png) | 6433479.516 ± 0.065 | -5.584 ± 0.067 |
| [220+330+210, 3 wavelet](wav3_330_210.png) | 6433479.448 ± 0.047 | -5.653 ± 0.049 |
| [220+210+320, negative mode, 3 wavelet](wav3_d210_320.png) | 6433479.500 ± 0.047 | -5.671 ± 0.048 |
| [220+210+320, 3 wavelet](wav3_210_320.png) | 6433479.422 ± 0.066 | -5.678 ± 0.068 |
| [220+210+221, 3 wavelet](wav3_210_221.png) | 6433479.416 ± 0.036 | -5.684 ± 0.039 |
| [220+221, 3 wavelet](wav3_221.png) | 6433479.379 ± 0.056 | -5.721 ± 0.058 |
| [220+210+221, negative mode, 3 wavelet](wav3_d210_221.png) | 6433479.413 ± 0.047 | -5.758 ± 0.048 |
| [220+330+210, negative mode, 3 wavelet](wav3_d330_210.png) | 6433479.413 ± 0.066 | -5.758 ± 0.067 |
| 220+440, negative mode, 3 wavelet (constrained) | 6433479.408 ± 0.063 | -5.763 ± 0.064 |
| [220+440, 3 wavelet](wav3_440.png) | 6433479.228 ± 0.068 | -5.872 ± 0.070 |
| 220+330+210+221, 3 wavelet (constrained) | 6433479.045 ± 0.027 | -6.055 ± 0.031 |
| 220+330+440, negative mode, 3 wavelet (constrained) | 6433479.060 ± 0.037 | -6.111 ± 0.038 |
| 220+330+221, 3 wavelet (constrained) | 6433478.978 ± 0.039 | -6.122 ± 0.042 |
| 220+330+440, 3 wavelet (constrained) | 6433478.976 ± 0.026 | -6.124 ± 0.030 |
| [220+440, negative mode, 3 wavelet](wav3_d440.png) | 6433479.030 ± 0.063 | -6.141 ± 0.064 |
| 220+330+210+440, negative mode, 3 wavelet (constrained) | 6433479.026 ± 0.064 | -6.145 ± 0.065 |
| 220+330+221, negative mode, 3 wavelet (constrained) | 6433478.980 ± 0.016 | -6.191 ± 0.020 |
| 220+330+210+440, 3 wavelet (constrained) | 6433478.908 ± 0.076 | -6.192 ± 0.077 |
| 220+330+210+221, negative mode, 3 wavelet (constrained) | 6433478.929 ± 0.061 | -6.242 ± 0.062 |
| [220+330+210+221, 3 wavelet](wav3_330_210_221.png) | 6433478.790 ± 0.026 | -6.310 ± 0.030 |
| [220+330+221, 3 wavelet](wav3_330_221.png) | 6433478.723 ± 0.039 | -6.377 ± 0.042 |
| [220+330+210+440, 3 wavelet](wav3_330_210_440.png) | 6433478.693 ± 0.075 | -6.407 ± 0.077 |
| [220+330+221, negative mode, 3 wavelet](wav3_d330_221.png) | 6433478.757 ± 0.016 | -6.415 ± 0.019 |
| [220+330+210+221, negative mode, 3 wavelet](wav3_d330_210_221.png) | 6433478.696 ± 0.060 | -6.475 ± 0.061 |
| [220+330+440, negative mode, 3 wavelet](wav3_d330_440.png) | 6433478.616 ± 0.036 | -6.556 ± 0.038 |
| [220+330+440, 3 wavelet](wav3_330_440.png) | 6433478.494 ± 0.026 | -6.606 ± 0.030 |
| [220+330+210+440, negative mode, 3 wavelet](wav3_d330_210_440.png) | 6433478.476 ± 0.063 | -6.696 ± 0.064 |
| [220, negative mode, 4 wavelet](wav4_d220.png) | 6433477.779 ± 0.012 | -7.393 ± 0.016 |
| 220+210, 4 wavelet (constrained) | 6433477.690 ± 0.053 | -7.411 ± 0.055 |
| [220, 4 wavelet](wav4_220.png) | 6433477.616 ± 0.036 | -7.484 ± 0.039 |
| [220+210, 4 wavelet](wav4_210.png) | 6433477.565 ± 0.053 | -7.535 ± 0.055 |
| 220+210, negative mode, 4 wavelet (constrained) | 6433477.532 ± 0.068 | -7.640 ± 0.069 |
| 220+210+320, negative mode, 4 wavelet (constrained) | 6433477.492 ± 0.044 | -7.679 ± 0.046 |
| [220+221, negative mode, 4 wavelet](wav4_d221.png) | 6433477.437 ± 0.048 | -7.735 ± 0.049 |
| 220+330, 4 wavelet (constrained) | 6433477.335 ± 0.037 | -7.765 ± 0.040 |
| 220+210+320, 4 wavelet (constrained) | 6433477.320 ± 0.027 | -7.780 ± 0.031 |
| [220+210, negative mode, 4 wavelet](wav4_d210.png) | 6433477.306 ± 0.067 | -7.865 ± 0.068 |
| 220+330+210, 4 wavelet (constrained) | 6433477.183 ± 0.045 | -7.917 ± 0.048 |
| 220+330, negative mode, 4 wavelet (constrained) | 6433477.239 ± 0.032 | -7.933 ± 0.034 |
| 220+330+210, negative mode, 4 wavelet (constrained) | 6433477.173 ± 0.057 | -7.998 ± 0.058 |
| 220+440, 4 wavelet (constrained) | 6433477.037 ± 0.037 | -8.063 ± 0.040 |
| [220+330, 4 wavelet](wav4_330.png) | 6433477.016 ± 0.037 | -8.084 ± 0.040 |
| [220+210+320, negative mode, 4 wavelet](wav4_d210_320.png) | 6433477.037 ± 0.044 | -8.135 ± 0.045 |
| [220+330, negative mode, 4 wavelet](wav4_d330.png) | 6433476.962 ± 0.032 | -8.209 ± 0.033 |
| 220+210+221, negative mode, 4 wavelet (constrained) | 6433476.952 ± 0.043 | -8.220 ± 0.044 |
| [220+210+320, 4 wavelet](wav4_210_320.png) | 6433476.870 ± 0.026 | -8.230 ± 0.030 |
| [220+330+210, negative mode, 4 wavelet](wav4_d330_210.png) | 6433476.855 ± 0.057 | -8.317 ± 0.058 |
| [220+210+221, negative mode, 4 wavelet](wav4_d210_221.png) | 6433476.850 ± 0.042 | -8.322 ± 0.044 |
| 220+330+210+440, negative mode, 4 wavelet (constrained) | 6433476.819 ± 0.058 | -8.353 ± 0.059 |
| [220+221, 4 wavelet](wav4_221.png) | 6433476.726 ± 0.065 | -8.374 ± 0.067 |
| [220+330+210, 4 wavelet](wav4_330_210.png) | 6433476.695 ± 0.045 | -8.405 ± 0.047 |
| 220+330+440, 4 wavelet (constrained) | 6433476.674 ± 0.040 | -8.426 ± 0.043 |
| 220+440, negative mode, 4 wavelet (constrained) | 6433476.741 ± 0.066 | -8.431 ± 0.067 |
| [220+440, 4 wavelet](wav4_440.png) | 6433476.668 ± 0.037 | -8.432 ± 0.040 |
| 220+330+440, negative mode, 4 wavelet (constrained) | 6433476.684 ± 0.045 | -8.488 ± 0.046 |
| 220+210+221, 4 wavelet (constrained) | 6433476.609 ± 0.029 | -8.491 ± 0.032 |
| 220+330+221, 4 wavelet (constrained) | 6433476.578 ± 0.030 | -8.522 ± 0.034 |
| [220+210+221, 4 wavelet](wav4_210_221.png) | 6433476.572 ± 0.028 | -8.529 ± 0.032 |
| 220+330+210+221, 4 wavelet (constrained) | 6433476.444 ± 0.051 | -8.657 ± 0.053 |
| 220+330+210+440, 4 wavelet (constrained) | 6433476.373 ± 0.035 | -8.727 ± 0.038 |
| 220+330+210+221, negative mode, 4 wavelet (constrained) | 6433476.411 ± 0.046 | -8.761 ± 0.048 |
| [220+440, negative mode, 4 wavelet](wav4_d440.png) | 6433476.395 ± 0.066 | -8.776 ± 0.067 |
| [220+330+221, 4 wavelet](wav4_330_221.png) | 6433476.313 ± 0.030 | -8.788 ± 0.034 |
| 220+330+221, negative mode, 4 wavelet (constrained) | 6433476.364 ± 0.045 | -8.808 ± 0.047 |
| [220+330+440, 4 wavelet](wav4_330_440.png) | 6433476.226 ± 0.040 | -8.874 ± 0.042 |
| [220+330+440, negative mode, 4 wavelet](wav4_d330_440.png) | 6433476.121 ± 0.044 | -9.051 ± 0.046 |
| [220+330+221, negative mode, 4 wavelet](wav4_d330_221.png) | 6433476.085 ± 0.045 | -9.086 ± 0.047 |
| [220+330+210+221, 4 wavelet](wav4_330_210_221.png) | 6433476.013 ± 0.050 | -9.087 ± 0.053 |
| [220+330+210+221, negative mode, 4 wavelet](wav4_d330_210_221.png) | 6433476.029 ± 0.046 | -9.143 ± 0.047 |
| [220+330+210+440, negative mode, 4 wavelet](wav4_d330_210_440.png) | 6433475.913 ± 0.057 | -9.259 ± 0.058 |
| [220+330+210+440, 4 wavelet](wav4_330_210_440.png) | 6433475.704 ± 0.033 | -9.396 ± 0.036 |
