#!/usr/bin/env bash
# Combine the posteriors of all the runs in this directory, weighting each
# run by its evidence, and plot the parameters common to all of them: the
# final mass, final spin, ringdown start time (delta_tc + t_switch), ra,
# dec and inclination. Only the parameters common to every run are combined,
# so no missing parameter is zeroed or drawn at random.
#
# Usage: ./combine_runs.sh [--cut]
#   default  combines */INFERENCE.hdf into combined.hdf and
#            combined_common.png
#   --cut    combines only the */posterior_cut.hdf files written by
#            cut_all_evidences.py (each weighted by its corrected evidence)
#            into combined_cut.hdf and combined_common_cut.png
# The expected values marked on the plot, and the time scale of the
# plotted ringdown time, are read from expected_params.txt (or
# expected_parameters.txt) in this directory. It works on the runs next to
# this script, wherever it is run from.
set -euo pipefail

INPUT_NAME=INFERENCE.hdf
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

# The expected (injected) values: every '...'-quoted entry of
# expected_params.txt in this directory (as written by get_expected_params.py),
# e.g. 'ringdown__final_mass:352.87'.
EXPECTED_FILE=expected_params.txt
if [[ ! -f $EXPECTED_FILE && -f expected_parameters.txt ]]; then
    EXPECTED_FILE=expected_parameters.txt
fi
if [[ ! -f $EXPECTED_FILE ]]; then
    echo "Error: no $EXPECTED_FILE in $PWD (write it with get_expected_params.py)" >&2
    exit 1
fi
EXPECTED=()
while IFS= read -r entry; do
    # older files call the inclination 'inclination'; in the results it is
    # ringdown__inclination
    if [[ $entry == inclination:* ]]; then
        entry=ringdown__$entry
    fi
    EXPECTED+=("$entry")
done < <(sed 's/\r$//' "$EXPECTED_FILE" | grep -o "'[^']*'" | tr -d "'")
if [[ ${#EXPECTED[@]} -eq 0 ]]; then
    echo "Error: no quoted 'parameter:value' entries in $EXPECTED_FILE" >&2
    exit 1
fi
# The plotted time parameter, e.g. (delta_tc + t_switch)/0.0017380630900662123:
# the part before the last colon of the expected entry that uses delta_tc, so
# that the plotted parameter and its expected value use the same time scale.
TIME_KEY=""
for entry in "${EXPECTED[@]}"; do
    if [[ $entry == *delta_tc* ]]; then
        TIME_KEY=${entry%:*}
        break
    fi
done
if [[ -z $TIME_KEY ]]; then
    echo "Error: no (delta_tc + t_switch) entry in $EXPECTED_FILE" >&2
    exit 1
fi
echo "Expected parameters from $EXPECTED_FILE:"
printf '  %s\n' "${EXPECTED[@]}"

pycbc_inference_marginalize_posteriors \
	--input-file "${INPUTS[@]}" \
	--output-file "$COMBINED" \
	--combine-via-sampling \
	--parameters \
		'ringdown__final_mass' \
		'ringdown__final_spin' \
		'ringdown__amp220_snr' \
		'delta_tc' \
		't_switch' \
		'ra' \
		'dec' \
		'ringdown__inclination' \
		'loglikelihood' \
		'logwt' \
	--force

pycbc_inference_plot_posterior \
        --input-file "$COMBINED" \
        --output-file "$PNG" \
        --parameters \
                'ringdown__final_mass:$M_f$' \
                'ringdown__final_spin:$\chi_f$' \
                "$TIME_KEY"':$t_{ringdown}~(M_f^{inj})$' \
                'ra:$\alpha$' \
                'dec:$\delta$' \
                'ringdown__inclination:$\iota$' \
	--expected-parameters "${EXPECTED[@]}" \
        --plot-scatter \
                --z-arg loglikelihood \
                --plot-maxl \
                --scatter-cmap viridis \
        --plot-marginal \
                --no-marginal-lines \
	--plot-contours \
		--max-kde-samples 200 \
		--contour-percentiles 50 90 \
		--contour-linestyles '-' ':' \
