#!/usr/bin/env bash
# Generate and run pycbc_inference_plot_posterior scripts, one per run.
#
# Every run directory next to this script is plotted, i.e. every directory
#   <prefix>220-<w>wavelet/          the 220-only run
#   <prefix>220_<lmn>-<w>wavelet/    with extra modes, e.g. qnmd220_330_210-2wavelet/
# with prefix qnm or qnmd and w a positive wavelet count. Each run is plotted
# to wav<w>_<mode>.png, with "d" before the mode for qnmd runs, e.g.
# wav1_220.png, wav1_330.png, wav2_d330_210.png. Every run plots
# ringdown__amp<lmn> for each of its extra modes; qnmd runs also plot
# ringdown__dbetarad and ringdown__dphisamp.
#
# Three lists below can limit which runs are plotted; an empty list allows
# everything:
#   MODES     the modes in addition to the 220: 220 for the 220-only run,
#             otherwise "_"-joined lmn strings, e.g. (220 330 330_210)
#   PREFIXES  qnm and/or qnmd, e.g. (qnmd)
#   WAVELETS  the wavelet counts, e.g. (1 2)
#
# If INPUT_NAME is empty, the single *.hdf file in each directory is used, or
# INFERENCE.hdf if there are several; set INPUT_NAME (or use --input-name) to
# pick a specific file name.
#
# With --cut, only the posterior_cut.hdf files written by cut_all_evidences.py
# are read, and the plots and scripts get a "_cut" suffix (wav1_330_cut.png,
# plot_330_cut.sh) so they don't overwrite the plots of the raw PE outputs.
# Both show the same parameters, including the intrinsic amplitudes
# ringdown__amp<lmn> that the cut was applied to.
#
# The expected (injected) values marked on the plots are read from
# expected_params.txt next to this script (expected_parameters.txt is also
# accepted), as written by get_expected_params.py: every '...'-quoted
# 'parameter:value' entry in it is used, and the (delta_tc + t_switch)/<x>
# time parameter in --parameters is taken from the entry that uses delta_tc,
# so the plotted time and its expected value use the same time scale. An
# entry for 'inclination' is renamed ringdown__inclination. The script stops
# if the file is missing.
#
# A directory with no .hdf file in it is skipped with a message.
#
# Usage: ./plot_results.sh [--cut] [--skip-existing]
#   For each run, cds into its directory, writes plot_<mode>.sh there and
#   runs it; the plot is written next to this script.
#
# Options:
#   -c, --cut             plot the posterior_cut.hdf files, to *_cut.png
#   -i, --input-name NAME plot the file NAME in every run directory
#   -s, --skip-existing   skip a run whose plot already exists
#   -h, --help            show this help
set -euo pipefail

usage() { sed -n '/^# Usage:/,/^set -euo/p' "$0" | sed -e '$d' -e 's/^# \{0,1\}//'; }

SKIP_EXISTING=0
CUT=0
INPUT_OPT=""
while [[ $# -gt 0 ]]; do
    case $1 in
        -c|--cut) CUT=1 ;;
        -i|--input-name)
            if [[ $# -lt 2 ]]; then
                echo "Error: $1 needs a file name" >&2; exit 1
            fi
            INPUT_OPT=$2; shift ;;
        -s|--skip-existing) SKIP_EXISTING=1 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Error: unknown option '$1'" >&2; usage >&2; exit 1 ;;
    esac
    shift
done

MODES=()      # empty = every mode found, e.g. (220 330 330_210)
PREFIXES=()   # empty = both qnm and qnmd, e.g. (qnmd)
WAVELETS=()   # empty = every wavelet count found, e.g. (1 2)
INPUT_NAME=""   # e.g. "result.hdf"; empty = auto-detect the one *.hdf file
RAW_NAME=INFERENCE.hdf   # used when a directory has several .hdf files
CUT_NAME=posterior_cut.hdf
EXPECTED_FILES=(expected_params.txt expected_parameters.txt)   # first found is used

if [[ $CUT -eq 1 && -n $INPUT_OPT ]]; then
    echo "Error: use --cut or --input-name, not both" >&2
    exit 1
fi
SUFFIX=""   # added to the plot and script names
if [[ $CUT -eq 1 ]]; then
    INPUT_NAME=$CUT_NAME
    SUFFIX=_cut
elif [[ -n $INPUT_OPT ]]; then
    INPUT_NAME=$INPUT_OPT
fi
if [[ -n $INPUT_NAME ]]; then
    echo "Plotting the $INPUT_NAME file of each run" >&2
fi

# Work from the directory containing this script, wherever it is run from.
SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$SCRIPT_DIR"

EXPECTED_FILE=""
for f in "${EXPECTED_FILES[@]}"; do
    if [[ -f $f ]]; then
        EXPECTED_FILE=$f
        break
    fi
done
if [[ -z $EXPECTED_FILE ]]; then
    echo "Error: no ${EXPECTED_FILES[0]} in $SCRIPT_DIR (write it with" \
         "get_expected_params.py)" >&2
    exit 1
fi

# The expected values: every '...'-quoted entry of the file,
# e.g. 'ringdown__final_mass:352.87'.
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
echo "Expected parameters from $SCRIPT_DIR/$EXPECTED_FILE:" >&2
printf '  %s\n' "${EXPECTED[@]}" >&2

# The --expected-parameters section of the plot scripts, one entry per line.
EXPECTED_BLOCK="        --expected-parameters \\"
for entry in "${EXPECTED[@]}"; do
    EXPECTED_BLOCK+=$'\n'"                '${entry}' \\"
done

# The plotted time parameter, e.g. (delta_tc + t_switch)/0.0017380630900662123:
# the part before the last colon of the expected entry that uses delta_tc.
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
echo "Time parameter: $TIME_KEY" >&2
TIME_LINE="                '${TIME_KEY}:\$t_{ringdown}~(M_f^{inj})\$' \\"

# Print the input file for a directory. Returns 2 if the directory has no
# .hdf file at all, or (with INPUT_NAME set) not that file (the caller skips
# it), 1 for any other problem.
find_input() {
    local dir=$1
    if [[ ! -d $dir ]]; then
        echo "Error: directory '$dir' not found" >&2
        return 1
    fi
    local files=("$dir"/*.hdf)
    if [[ ! -f ${files[0]} ]]; then
        return 2
    fi
    if [[ -n $INPUT_NAME ]]; then
        if [[ ! -f $dir/$INPUT_NAME ]]; then
            return 2
        fi
        echo "$dir/$INPUT_NAME"
        return 0
    fi
    if [[ ${#files[@]} -gt 1 ]]; then
        if [[ -f $dir/$RAW_NAME ]]; then
            echo "$dir/$RAW_NAME"
            return 0
        fi
        echo "Error: several .hdf files in '$dir'; use --input-name:" >&2
        printf '  %s\n' "${files[@]}" >&2
        return 1
    fi
    echo "${files[0]}"
}

for MODE in ${MODES[@]+"${MODES[@]}"}; do
    if [[ ! $MODE =~ ^[0-9]{3}(_[0-9]{3})*$ ]]; then
        echo "Error: MODES entry '$MODE' is not 220 or a '_'-separated list of" \
             "three-digit lmn strings (use PREFIXES for qnmd runs)" >&2
        exit 1
    fi
done
for PREFIX in ${PREFIXES[@]+"${PREFIXES[@]}"}; do
    if [[ $PREFIX != qnm && $PREFIX != qnmd ]]; then
        echo "Error: PREFIXES entries must be qnm or qnmd (got '$PREFIX')" >&2
        exit 1
    fi
done
for W in ${WAVELETS[@]+"${WAVELETS[@]}"}; do
    if [[ ! $W =~ ^[1-9][0-9]*$ ]]; then
        echo "Error: WAVELETS entries must be positive integers (got '$W')" >&2
        exit 1
    fi
done

# True if $1 is in the remaining arguments, or if there are none (an empty
# list allows everything).
allowed() {
    local want=$1 x
    shift
    [[ $# -eq 0 ]] && return 0
    for x in "$@"; do
        [[ $x == "$want" ]] && return 0
    done
    return 1
}

# Every run directory here, as "<w>:<prefix>:<mode>", sorted by wavelet
# count, then prefix, then mode.
RUN_RE='^(qnmd?)220(_([0-9]{3}(_[0-9]{3})*))?-([1-9][0-9]*)wavelet$'
JOBS=()
while IFS= read -r JOB; do
    [[ -n $JOB ]] && JOBS+=("$JOB")
done < <(
    for DIR in qnm*220*-*wavelet; do
        [[ -d $DIR && $DIR =~ $RUN_RE ]] || continue
        PREFIX=${BASH_REMATCH[1]}
        MODE=${BASH_REMATCH[3]:-220}
        W=${BASH_REMATCH[5]}
        allowed "$PREFIX" ${PREFIXES[@]+"${PREFIXES[@]}"} || continue
        allowed "$MODE" ${MODES[@]+"${MODES[@]}"} || continue
        allowed "$W" ${WAVELETS[@]+"${WAVELETS[@]}"} || continue
        printf '%s:%s:%s\n' "$W" "$PREFIX" "$MODE"
    done | sort -t : -k1,1n -k2,2 -k3,3
)
if [[ ${#JOBS[@]} -eq 0 ]]; then
    echo "Error: no run directories (qnm[d]220[_<modes>]-<w>wavelet) to plot" \
         "in $SCRIPT_DIR" >&2
    exit 1
fi
echo "Plotting ${#JOBS[@]} runs" >&2

SKIPPED=()
SKIPPED_EXISTING=()
for JOB in "${JOBS[@]}"; do
    IFS=: read -r W PREFIX MODE <<< "$JOB"

    # qnmd runs get the extra dbetarad/dphisamp parameters and a "d" before
    # the mode in the plot and script names.
    D=""
    if [[ $PREFIX == qnmd ]]; then
        D=d
    fi
    TAG=wav${W}_${D}${MODE}   # names this run in messages and the plot file

    if [[ $MODE == 220 ]]; then
        DIR=${PREFIX}220-${W}wavelet
        AMPS=()
    else
        DIR=${PREFIX}220_${MODE}-${W}wavelet
        IFS=_ read -r -a AMPS <<< "$MODE"
    fi

    PNG=${TAG}${SUFFIX}.png
    if [[ $SKIP_EXISTING -eq 1 && -f $PNG ]]; then
        echo "Skipping $TAG: $PNG already exists"
        SKIPPED_EXISTING+=("$TAG")
        continue
    fi

    RC=0
    INPUT=$(find_input "$DIR") || RC=$?
    if [[ $RC -eq 2 ]]; then
        echo "Skipping $TAG: no ${INPUT_NAME:-.hdf file} in $DIR"
        SKIPPED+=("$TAG")
        continue
    elif [[ $RC -ne 0 ]]; then
        exit "$RC"
    fi
    INPUT=${INPUT##*/}   # file name only, since we run from inside $DIR
    OUT=plot_${D}${MODE}${SUFFIX}.sh

    cd "$DIR"

    # The script is assembled from pieces: the header, one line per
    # ringdown__amp<lmn>, the time parameter, the remaining parameters (with
    # dbetarad/dphisamp only for qnmd runs), the
    # expected-parameters section and the plot options. The quoted heredocs
    # are written verbatim; only @PNG@ is substituted.
    {
        sed "s/@PNG@/${PNG}/g" <<'EOF'
#!/usr/bin/env bash
FILENAME=$1
NAME=${FILENAME%%.*}

pycbc_inference_plot_posterior \
        --input-file $FILENAME \
        --output-file ../@PNG@ \
        --parameters \
                'ringdown__final_mass:$M_f$' \
                'ringdown__final_spin:$\chi_f$' \
EOF
        for LMN in ${AMPS[@]+"${AMPS[@]}"}; do
            printf "                'ringdown__amp%s:\$A_{%s}/A_{220}\$' \\\\\n" "$LMN" "$LMN"
        done
        printf '%s\n' "$TIME_LINE"
        cat <<'EOF'
                'ra:$\alpha$' \
                'dec:$\delta$' \
                'ringdown__amp220_snr:$\rho_{220}$' \
                'inspiral__amp1_snr:$\rho_1$' \
                'ringdown__inclination:$\iota$' \
EOF
        if [[ -n $D ]]; then
            cat <<'EOF'
                'ringdown__dbetarad * pi:$\Delta \beta$' \
                'ringdown__dphisamp - pi:$\Delta \phi$' \
EOF
        fi
        printf '%s\n' "$EXPECTED_BLOCK"
        cat <<'EOF'
        --plot-scatter \
                --z-arg loglikelihood \
                --plot-maxl \
                --scatter-cmap viridis \
        --plot-marginal \
                --no-marginal-lines
EOF
    } > "$OUT"

    chmod +x "$OUT"
    echo "Wrote $DIR/$OUT"

    echo "Running $DIR/$OUT on $DIR/$INPUT ..."
    ./"$OUT" "$INPUT"
    echo "Finished $DIR/$OUT -> $PNG"

    cd "$SCRIPT_DIR"
done

if [[ ${#SKIPPED[@]} -gt 0 ]]; then
    echo "Skipped (no ${INPUT_NAME:-.hdf file}): ${SKIPPED[*]}"
fi
if [[ ${#SKIPPED_EXISTING[@]} -gt 0 ]]; then
    echo "Skipped (png already exists): ${SKIPPED_EXISTING[*]}"
fi

