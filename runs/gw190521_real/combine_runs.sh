#!/usr/bin/env bash
# Combine the posteriors of all the runs in this directory, weighting each
# run by its evidence, and plot the parameters common to all of them: the
# final mass, final spin, ringdown start time (delta_tc + t_switch), ra,
# dec and inclination. Only the parameters common to every run are combined,
# so no missing parameter is zeroed or drawn at random.
#
# Usage: ./combine_runs.sh [--cut]
#   default  combines */posterior.hdf into combined.hdf and
#            combined_common.png
#   --cut    combines only the */posterior_cut.hdf files written by
#            cut_all_evidences.py (each weighted by its corrected evidence)
#            into combined_cut.hdf and combined_common_cut.png
# These are runs on the real data, so there are no expected values to mark
# on the plot. The ringdown time is plotted in ms after the trigger time,
# (delta_tc + t_switch)*1000. It works on the runs next to this script,
# wherever it is run from.
set -euo pipefail

INPUT_NAME=posterior.hdf
SUFFIX=""
case ${1:-} in
    "") ;;
    -c|--cut) INPUT_NAME=posterior_cut.hdf; SUFFIX=_cut ;;
    -h|--help) sed -n '/^# Usage:/,/^set -euo/p' "$0" | sed -e '$d' -e 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Error: unknown option '$1'" >&2; exit 1 ;;
esac

cd "$(dirname "${BASH_SOURCE[0]}")"

shopt -s nullglob
INPUTS=(*/"$INPUT_NAME")
if [[ ${#INPUTS[@]} -eq 0 ]]; then
    echo "Error: no */$INPUT_NAME files in $PWD" >&2
    exit 1
fi
echo "Combining ${#INPUTS[@]} */$INPUT_NAME files"
COMBINED=combined${SUFFIX}.hdf
PNG=combined_common${SUFFIX}.png

# The plotted time parameter: the ringdown start time in ms after the
# trigger time.
TIME_KEY='(delta_tc + t_switch)*1000'

pycbc_inference_marginalize_posteriors \
	--input-file "${INPUTS[@]}" \
	--output-file "$COMBINED" \
	--combine-via-sampling \
	--parameters \
		'ringdown__final_mass' \
		'ringdown__final_spin' \
		'delta_tc' \
		't_switch' \
		'ra' \
		'dec' \
		'ringdown__inclination' \
		'loglikelihood' \
	--force

pycbc_inference_plot_posterior \
        --input-file "$COMBINED" \
        --output-file "$PNG" \
        --parameters \
		'ringdown__final_mass:$M_f$' \
		'ringdown__final_spin:$\chi_f$' \
		"$TIME_KEY"':$t_{ringdown}~(\mathrm{ms})$' \
		'ra' 'dec' \
		'ringdown__inclination:$\iota$' \
        --plot-scatter \
                --z-arg loglikelihood \
                --plot-maxl \
                --scatter-cmap viridis \
        --plot-marginal \
                --no-marginal-lines \
	--plot-contours \
		--max-kde-samples 200 \
		--contour-percentiles 50 90 \
		--contour-linestyles ':' '-' \
