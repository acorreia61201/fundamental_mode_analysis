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
| unconstrained | 18.578 ± 0.145 | 8 | 2 |

## Evidences for specific modes

The natural-log Bayes factor of each mode, $`\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}`$, where the $`N_{lmn}`$ runs $`k`$ contain the mode and the $`N_0`$ runs $`j`$ don't. For the 330, 210 and 221, only the runs whose modes beyond the 220 are the 330, 210 and/or 221 are used (the 220-only runs included); for the 440, only the runs whose modes beyond the 220 are the 330, 210 and/or 440. Only the unconstrained runs are used, as they are the only ones with a Bayes factor in the table above. Rows are sorted by $`\log \mathcal{B}`$.

| Mode | ln B | N_lmn | N_0 |
|---|---:|---:|---:|
| 210 (unconstrained) | 20.187 ± 0.145 | 4 | 5 |
| 221 (unconstrained) | -213.025 ± 0.136 | 3 | 6 |
| 330 (unconstrained) | -2270.181 ± 0.113 | 2 | 7 |
| 440 (unconstrained) | n/a | 0 | 6 |

## Is there support for the highly precessing case?

The natural-log Bayes factor of the $`N_k`$ constrained 220+210, 220+210+221 and 220+210+320 runs $`k`$ (with and without the negative mode) against all $`N_j`$ constrained runs $`j`$ (the runs $`k`$ included): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$.

No constrained evidences were found.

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
| 220+210, 2 wavelet | -331179.400 ± 0.095 | 2269.515 ± 0.122 |
| 220, 2 wavelet | -331199.364 ± 0.110 | 2249.550 ± 0.134 |
| 220+221, 2 wavelet | -331393.118 ± 0.097 | 2055.797 ± 0.123 |
| [220+210+221](wav1_210_221.png) | -333443.860 ± 0.089 | 5.054 ± 0.118 |
| [220](wav1_220.png) | -333448.915 ± 0.077 | 0 (reference) |
| [220+221](wav1_221.png) | -333449.563 ± 0.077 | -0.648 ± 0.109 |
| [220+210](wav1_210.png) | -333450.441 ± 0.073 | -1.526 ± 0.106 |
| [220+330](wav1_330.png) | -333451.134 ± 0.078 | -2.219 ± 0.109 |
| [220+210+320](wav1_210_320.png) | -333451.497 ± 0.075 | -2.582 ± 0.107 |
| 220+330+210 | -333452.182 ± 0.074 | -3.267 ± 0.107 |

### Skipped runs

- qnm220-3wavelet: no .hdf file
- qnm220_210-3wavelet: no .hdf file
- qnm220_210_221-2wavelet: no .hdf file
- qnm220_210_221-3wavelet: no .hdf file
- qnm220_210_320-2wavelet: no .hdf file
- qnm220_210_320-3wavelet: no .hdf file
- qnm220_221-3wavelet: no .hdf file
- qnm220_330-2wavelet: no .hdf file
- qnm220_330-3wavelet: no .hdf file
- qnm220_330_210-2wavelet: no .hdf file
- qnm220_330_210-3wavelet: no .hdf file
- qnm220_330_210_221-1wavelet: no .hdf file
- qnm220_330_210_221-2wavelet: no .hdf file
- qnm220_330_210_221-3wavelet: no .hdf file
- qnm220_330_210_440-1wavelet: no .hdf file
- qnm220_330_210_440-2wavelet: no .hdf file
- qnm220_330_210_440-3wavelet: no .hdf file
- qnm220_330_221-1wavelet: no .hdf file
- qnm220_330_221-2wavelet: no .hdf file
- qnm220_330_221-3wavelet: no .hdf file
- qnm220_330_440-1wavelet: no .hdf file
- qnm220_330_440-2wavelet: no .hdf file
- qnm220_330_440-3wavelet: no .hdf file
- qnm220_440-1wavelet: no .hdf file
- qnm220_440-2wavelet: no .hdf file
- qnm220_440-3wavelet: no .hdf file
- qnmd220-1wavelet: no .hdf file
- qnmd220-2wavelet: no .hdf file
- qnmd220-3wavelet: no .hdf file
- qnmd220_210-1wavelet: no .hdf file
- qnmd220_210-2wavelet: no .hdf file
- qnmd220_210-3wavelet: no .hdf file
- qnmd220_210_221-1wavelet: no .hdf file
- qnmd220_210_221-2wavelet: no .hdf file
- qnmd220_210_221-3wavelet: no .hdf file
- qnmd220_210_320-1wavelet: no .hdf file
- qnmd220_210_320-2wavelet: no .hdf file
- qnmd220_210_320-3wavelet: no .hdf file
- qnmd220_221-1wavelet: no .hdf file
- qnmd220_221-2wavelet: no .hdf file
- qnmd220_221-3wavelet: no .hdf file
- qnmd220_330-1wavelet: no .hdf file
- qnmd220_330-2wavelet: no .hdf file
- qnmd220_330-3wavelet: no .hdf file
- qnmd220_330_210-1wavelet: no .hdf file
- qnmd220_330_210-2wavelet: no .hdf file
- qnmd220_330_210-3wavelet: no .hdf file
- qnmd220_330_210_221-1wavelet: no .hdf file
- qnmd220_330_210_221-2wavelet: no .hdf file
- qnmd220_330_210_221-3wavelet: no .hdf file
- qnmd220_330_210_440-1wavelet: no .hdf file
- qnmd220_330_210_440-2wavelet: no .hdf file
- qnmd220_330_210_440-3wavelet: no .hdf file
- qnmd220_330_221-1wavelet: no .hdf file
- qnmd220_330_221-2wavelet: no .hdf file
- qnmd220_330_221-3wavelet: no .hdf file
- qnmd220_330_440-1wavelet: no .hdf file
- qnmd220_330_440-2wavelet: no .hdf file
- qnmd220_330_440-3wavelet: no .hdf file
- qnmd220_440-1wavelet: no .hdf file
- qnmd220_440-2wavelet: no .hdf file
- qnmd220_440-3wavelet: no .hdf file
