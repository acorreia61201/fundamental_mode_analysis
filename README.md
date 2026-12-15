# Searching for fundamental ringdown modes in GWs

Workspace for analyzing the ringdowns of GW190521, GW231123, and injections with significant fundamental mode contributions

## Requirements

You will need the most recent version of PYCBC (installable via `pip`). Additionally, you will need the wavelet waveform plugin: https://github.com/acorreia61201/wavelet_merger_model.

## File structure

### Configs

The `configs` top-level directory contains the configuration files for each run. 
Settings common to each run are stored in `prior_common.ini`.
Each QNM configuration has its own file titled `prior_ringdown_{qnm}.ini`. QNM models with equatorial asymmetry allowed are denoted `prior_ringdown_d{qnm}.ini`.
Each waveform has its own file titled `data-{event}.ini` (or `data-{injection}.ini` for injection runs). Most runs require a common `data.ini` file to set boiler-plate settings.
Each number of wavelets has its own file titled `prior_inspiral_{n}wavelet.ini`.
Sampler settings are stored in `sampler.ini`.
Model settings are stored in `model.ini`. Options specific to gating are stored in `gate_fixed_edge_*.ini`.
The executable `check_configs.py` makes sure that the composite config files to be run from the `runs` directory contain all the proper parameters.

### Data

Models that analyze real data point to `data`. The .gwf files are not included here, but can be obtained from GWOSC and placed in the correspondingly named event folder.

### Injections

Models that analyze zero-noise injections point to `injections`, with subdirectories indicating the event being emulated.
Files in `gw190521` indicate injections that mimic published hypotheses for GW190521 QNM contents.
Files in `gw231123` indicate injections generated using the maximum likelihood points from the LVK's published results for GW231123, one for each IMR model used.

### PSDs

PSDs required for running analyses on injections are stored in `psds`, and can be extracted from the GWOSC data.

### Runs and results

Results from runs are stored in `runs`, with subdirectories grouping together runs on either a single event (`*_real`) or a series of injections emulating a single event (`*_injections`). In a real workspace, this would also be where the raw inference outputs are written.

Results for specific suites of runs can be found at the following:

[GW190521](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_real/results.md) (in progress)

[GW231123](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw231123_real/results.md) (in progress)

*GW190521-like injections*

[q = 1, nonspinning, snr = 15](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_injections/nrsur_q1_nonspin_snr15/results.md)

[q = 4, nonspinning, snr = 15](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_injections/nrsur_q4_nonspin_snr15/results.md)

[q = 4, nonspinning, snr = 30](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_injections/nrsur_q4_nonspin_snr30/results.md)

[q = 7, nonspinning, snr = 15](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_injections/seobnr_q7_nonspin_snr15/results.md)

[q = 4, precessing, snr = 15](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/runs/gw190521_injections/sxs_q4_prec_snr15/results.md)

*GW231123-like injections*

[NRSur7dq4 maxL](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/injections/gw231123/nrsur/results.md) (in progress)

[IMRPhenomTPHM maxL](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/injections/gw231123/phenomtphm/results.md) (in progress)

[IMRPhenomXO4a maxL](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/injections/gw231123/phenomxo4a/results.md) (in progress)

[IMRPhenomXPHM-SpinTaylor maxL](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/injections/gw231123/phenomxphm-spintaylor/results.md) (in progress)

[SEOBNRv5 maxL](https://github.com/acorreia61201/fundamental_mode_analysis/blob/main/injections/gw231123/seobnr/results.md) (in progress)

