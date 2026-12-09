#!/usr/bin/env bash
# Collect the evidence comparison of the uncut and cut runs, and the combined
# posterior plots, into one Markdown file.
#
# Run this from the injection directory holding the plots. It reads the saved
# output of print_evidences.py for the raw PE outputs and for the
# posterior_cut.hdf files written by cut_all_evidences.py, e.g.
#     ./print_evidences.py > evidences.txt
#     ./print_evidences.py --cut > evidences_cut.txt
# and writes:
#   1. the combined posterior plots, combined_common.png (from
#      ./combine_runs.sh) and combined_common_cut.png (from
#      ./combine_runs.sh --cut); a link is written even if a plot isn't there
#      yet, with a warning,
#   2. one table with, for every run, its log evidence and its Δ ln Z (the
#      natural-log Bayes factor against the matching 220-only run) without
#      and with the amplitude cut. The 220-only reference runs are in the
#      table too, with Δ ln Z = 0. A run missing from one of the evidence
#      files gets "n/a" there. Rows are sorted from highest to lowest Δ ln Z
#      of the uncut runs (of the cut runs with --sort cut); runs with no
#      Δ ln Z come last. Each run's name links to its plot,
#      wav<w>_[d]<mode>.png (from ./plot_results.sh), and a "cut" link
#      follows it for wav<w>_[d]<mode>_cut.png (from ./plot_results.sh
#      --cut); a plot that doesn't exist is left out, and a run with no
#      uncut plot is named in plain text,
#   3. any runs print_evidences.py skipped, for either set.
#
# Usage: ./report.sh [--sort uncut|cut] [evidence_file [cut_evidence_file
#                    [output_file]]]
#   evidence_file      default: evidences.txt
#   cut_evidence_file  default: evidences_cut.txt
#   output_file        default: results.md
# A missing evidence file is a warning (its columns are all "n/a"), unless
# both are missing.
set -euo pipefail

SORT_BY=uncut
while [[ $# -gt 0 ]]; do
    case $1 in
        --sort)
            if [[ $# -lt 2 || ( $2 != uncut && $2 != cut ) ]]; then
                echo "Error: --sort takes 'uncut' or 'cut'" >&2
                exit 1
            fi
            SORT_BY=$2
            shift 2 ;;
        -h|--help)
            sed -n '/^# Collect/,/^set -euo/p' "$0" | sed -e '$d' -e 's/^# \{0,1\}//'
            exit 0 ;;
        -*) echo "Error: unknown option '$1'" >&2; exit 1 ;;
        *) break ;;
    esac
done
EVIDENCE_FILE=${1:-evidences.txt}
CUT_EVIDENCE_FILE=${2:-evidences_cut.txt}
OUTPUT_FILE=${3:-results.md}

if [[ ! -f $EVIDENCE_FILE && ! -f $CUT_EVIDENCE_FILE ]]; then
    echo "Error: neither '$EVIDENCE_FILE' nor '$CUT_EVIDENCE_FILE' found" >&2
    exit 1
fi
for f in "$EVIDENCE_FILE" "$CUT_EVIDENCE_FILE"; do
    if [[ ! -f $f ]]; then
        echo "Warning: '$f' not found; its columns will be n/a" >&2
    fi
done

# The plot links are relative to the current directory, so they only work if
# the report is written here too.
if [[ $(cd "$(dirname "$OUTPUT_FILE")" 2>/dev/null && pwd -P) != "$(pwd -P)" ]]; then
    echo "Warning: $OUTPUT_FILE is not in the current directory; its plot" \
         "links (relative to this directory) will not resolve from there" >&2
fi

# Turn a mode string into a title: 220 -> "220", 330_210 -> "220+330+210",
# and a leading "d" (dbeta/dphi runs) adds ", negative mode".
mode_title() {
    local mode=$1 suffix="" title
    if [[ $mode == d* ]]; then
        suffix=", negative mode"
        mode=${mode#d}
    fi
    if [[ $mode == 220 ]]; then
        title=220
    else
        title="220+${mode//_/+}"
    fi
    printf '%s%s' "$title" "$suffix"
}

# Directory name -> mode string, e.g. qnmd220_330-1wavelet -> d330,
# qnm220-1wavelet -> 220. Any -<n>wavelet ending is ignored here.
dir_mode() {
    local dir=${1%-*wavelet} d=""
    if [[ $dir == qnmd220* ]]; then
        d=d
        dir=${dir#qnmd220}
    else
        dir=${dir#qnm220}
    fi
    if [[ -z $dir ]]; then
        printf '%s220' "$d"
    else
        printf '%s%s' "$d" "${dir#_}"
    fi
}

# Table title for a run directory: the mode title, plus ", <n> wavelet" when
# the directory ends in -<n>wavelet with n other than 1,
# e.g. qnm220_330-2wavelet -> "220+330, 2 wavelet".
dir_title() {
    local dir=$1 n=""
    if [[ $dir == *-*wavelet ]]; then
        n=${dir##*-}
        n=${n%wavelet}
    fi
    mode_title "$(dir_mode "$dir")"
    if [[ -n $n && $n != 1 ]]; then
        printf ', %s wavelet' "$n"
    fi
}

# Plot file of a run directory: qnm[d]220[_<mode>]-<w>wavelet ->
# wav<w>_[d]<mode><suffix>.png, e.g. qnmd220_330-2wavelet with suffix _cut ->
# wav2_d330_cut.png.
dir_png() {
    local dir=$1 suffix=$2 w
    w=${dir##*-}
    w=${w%wavelet}
    printf 'wav%s_%s%s.png' "$w" "$(dir_mode "$dir")" "$suffix"
}

# Markdown link target; targets can't contain spaces unless wrapped in <...>.
link_target() {
    if [[ $1 == *" "* ]]; then
        printf '<%s>' "$1"
    else
        printf '%s' "$1"
    fi
}

# Run name for a table row: linked to its plot if that exists (plain text
# otherwise), followed by a link to its cut plot if that exists.
linked_title() {
    local dir=$1 title png cut_png out
    title=$(dir_title "$dir")
    png=$(dir_png "$dir" "")
    cut_png=$(dir_png "$dir" _cut)
    if [[ -f $png ]]; then
        out="[$title]($(link_target "$png"))"
    else
        out=$title
    fi
    if [[ -f $cut_png ]]; then
        out="$out ([cut]($(link_target "$cut_png")))"
    fi
    printf '%s' "$out"
}

# Pull the pieces out of one print_evidences.py output as tab-separated
# records, each starting with the given tag (U for uncut, C for cut):
#   <tag> REF   <dir> <ln Z>
#   <tag> ROW   <dir> <ln Z> <Δ ln Z or n/a>
#   <tag> SKIP  <message>
parse_evidence() {
    local file=$1 tag=$2
    [[ -f $file ]] || return 0
    sed 's/\r$//' "$file" | awk -v tag="$tag" '
        BEGIN { OFS = "\t" }
        /^Skipping / { sub(/^Skipping /, ""); print tag, "SKIP", $0; next }
        /^220-only log evidence/ { section = "ref"; next }
        /^Log evidence relative/ { section = "rows"; next }
        NF == 0 { next }
        section == "ref" {
            if ($0 !~ /not available/) print tag, "REF", $1, $5 " ± " $7
            next
        }
        section == "rows" {
            if ($1 == "directory") next
            lnz = $2 " ± " $4
            if ($5 == "n/a") print tag, "ROW", $1, lnz, "n/a"
            else print tag, "ROW", $1, lnz, $5 " ± " $7
        }
    '
}

RECORDS=$(parse_evidence "$EVIDENCE_FILE" U; parse_evidence "$CUT_EVIDENCE_FILE" C)
if ! grep -qE $'^[UC]\t(ROW|REF)' <<< "$RECORDS"; then
    echo "Error: no evidence results found in '$EVIDENCE_FILE' or" \
         "'$CUT_EVIDENCE_FILE' (are they the output of print_evidences.py?)" >&2
    exit 1
fi

# One line per run with both sets, sorted, as tab-separated
#   <dir> <ln Z> <Δ ln Z> <ln Z cut> <Δ ln Z cut>
# The reference runs get Δ ln Z = 0 in the set they appear in.
merged_rows() {
    printf '%s\n' "$RECORDS" | awk -F'\t' -v sortby="$SORT_BY" '
        BEGIN { OFS = "\t" }
        $2 == "REF" || $2 == "ROW" {
            dir = $3
            if (!(dir in seen)) { seen[dir] = 1; order[++n] = dir }
            delta = ($2 == "REF") ? "0 (reference)" : $5
            lnz[$1, dir] = $4
            dl[$1, dir] = delta
        }
        END {
            key = (sortby == "cut") ? "C" : "U"
            for (i = 1; i <= n; i++) {
                dir = order[i]
                u = ((("U", dir) in lnz) ? lnz["U", dir] : "n/a")
                du = ((("U", dir) in dl) ? dl["U", dir] : "n/a")
                c = ((("C", dir) in lnz) ? lnz["C", dir] : "n/a")
                dc = ((("C", dir) in dl) ? dl["C", dir] : "n/a")
                d = ((key, dir) in dl) ? dl[key, dir] : "n/a"
                split(d, parts, " ")
                # sort keys: rows with no Δ ln Z last, then by Δ ln Z
                if (d == "n/a") { missing = 1; value = 0 }
                else { missing = 0; value = parts[1] + 0 }
                print missing, value, i, dir, u, du, c, dc
            }
        }
    ' | sort -t $'\t' -k1,1n -k2,2gr -k3,3n | cut -f 4-
    return 0
}

COMBINED_PLOT=combined_common.png
COMBINED_CUT_PLOT=combined_common_cut.png
for plot in "$COMBINED_PLOT" "$COMBINED_CUT_PLOT"; do
    if [[ ! -f $plot ]]; then
        echo "Warning: $plot not found; leaving a link to it in the report" >&2
    fi
done

# Markdown image line for a plot, linked by a path relative to the report.
image_line() {
    echo "![$1]($(link_target "$2"))"
}

{
    echo "# Ringdown mode comparison"
    echo
    echo "## Combined posterior from all runs"
    echo
    image_line "Combined posterior from all runs" "$COMBINED_PLOT"
    echo
    echo "## Combined posterior from all cut runs"
    echo
    echo "From the posterior_cut.hdf files, each run weighted by its corrected"
    echo "evidence."
    echo
    image_line "Combined posterior from all cut runs" "$COMBINED_CUT_PLOT"
    echo
    echo "## Log evidence"
    echo
    echo "Δ ln Z is each run's log evidence minus that of the matching 220-only run"
    echo "(the natural-log Bayes factor against the 220-only model). The cut columns"
    echo "are from the posterior_cut.hdf files: the posteriors cut on the intrinsic"
    echo "amplitudes ringdown__amp<lmn> (all modes but 220 and 221), with their"
    echo "evidences corrected for the restricted prior (each file's"
    echo "evidence_cut_constraint attribute records its cut)."
    echo "Rows are sorted by the Δ ln Z of the $SORT_BY runs."
    echo
    echo "| Modes | ln Z | Δ ln Z | ln Z (cut) | Δ ln Z (cut) |"
    echo "|---|---:|---:|---:|---:|"
    while IFS=$'\t' read -r dir lnz diff lnz_cut diff_cut; do
        [[ -n $dir ]] || continue
        printf '| %s | %s | %s | %s | %s |\n' "$(linked_title "$dir")" \
            "$lnz" "$diff" "$lnz_cut" "$diff_cut"
    done <<< "$(merged_rows)"

    if grep -qE $'^[UC]\tSKIP' <<< "$RECORDS"; then
        echo
        echo "### Skipped runs"
        echo
        while IFS=$'\t' read -r tag kind message; do
            if [[ $kind == SKIP ]]; then
                if [[ $tag == C ]]; then
                    echo "- cut: $message"
                else
                    echo "- $message"
                fi
            fi
        done <<< "$RECORDS"
    fi
} > "$OUTPUT_FILE"

echo "Wrote $OUTPUT_FILE"
