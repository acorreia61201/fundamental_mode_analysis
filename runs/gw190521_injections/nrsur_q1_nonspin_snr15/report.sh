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
#   2. the combined natural-log Bayes factor of one set of runs (the N_k
#      runs k) against another (the N_j runs j). With every run equally
#      likely a priori,
#          ln B = logsumexp(ln Z_k) - logsumexp(ln Z_j) + ln N_j - ln N_k.
#      The runs counted are the qnm220*/qnmd220* directories holding at
#      least one .hdf file (directories without results are not counted),
#      and a run's modes are read from its name, e.g. qnmd220_330-2wavelet
#      has the 330. The ln Z are the ones in the log evidence table (3). A
#      counted run with no evidence in a set is left out of that set's sums,
#      with a warning. Each comparison is made for the unconstrained and the
#      constrained runs separately (the 220+221 and 220-only runs, which
#      have nothing cut, use their unconstrained evidence in the
#      constrained set), and rows are sorted from highest to lowest ln B.
#      There are three sections:
#      a. "Is at least one other mode detectable?": the runs with any mode
#         besides the 220 against the 220-only runs (qnm220-*, qnmd220-*),
#      b. "Evidences for specific modes": among the runs whose modes beyond
#         the 220 are only the 330, 210 and/or 221 (the 220-only runs
#         included), the runs with the 330 against those without, and the
#         same for the 210 and the 221; and among the runs whose modes
#         beyond the 220 are only the 330, 210 and/or 440, the runs with
#         the 440 against those without. Only the set (unconstrained or
#         constrained) with the higher ln B in section a is used (both if
#         neither has one),
#      c. "Is there support for the highly precessing case?": the
#         constrained 220+210, 220+210+221 and 220+210+320 runs (with and
#         without the negative mode) against all the constrained runs,
#   3. one table with a row for every run's log evidence and its Δ ln Z
#      (the natural-log Bayes factor against the matching 220-only run),
#      and a separate row for its constrained run (the posterior_cut.hdf),
#      named "<modes> (constrained)". The 220-only reference runs are in the
#      table too, with Δ ln Z = 0. Runs with no mode beyond the 220 and 221
#      have no cut applied (their posterior_cut.hdf is the full posterior),
#      so they get no constrained row. Rows are sorted from highest to lowest
#      Δ ln Z, constrained and unconstrained together; with --group each
#      constrained row follows its unconstrained row instead, the pairs
#      sorted by the unconstrained Δ ln Z. Rows with no Δ ln Z come last.
#      Each unconstrained run's name links to its plot,
#      wav<w>_[d]<mode>.png (from ./plot_results.sh), and each constrained
#      run's name to wav<w>_[d]<mode>_cut.png (from ./plot_results.sh
#      --cut); a name whose plot doesn't exist is plain text,
#   4. any runs print_evidences.py skipped, for either set.
#
# Usage: ./report.sh [--group] [evidence_file [cut_evidence_file
#                    [output_file]]]
#   evidence_file      default: evidences.txt
#   cut_evidence_file  default: evidences_cut.txt
#   output_file        default: results.md
# A missing evidence file is a warning (its rows are left out), unless both
# are missing.
set -euo pipefail

GROUP=0
while [[ $# -gt 0 ]]; do
    case $1 in
        --group) GROUP=1; shift ;;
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
        echo "Warning: '$f' not found; its rows will be left out" >&2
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

# Run name for a table row: "<modes>" for the unconstrained run (tag U) and
# "<modes> (constrained)" for its cut (tag C), linked to the matching plot
# if that exists, plain text otherwise.
linked_title() {
    local dir=$1 tag=$2 title png
    title=$(dir_title "$dir")
    if [[ $tag == C ]]; then
        title="$title (constrained)"
        png=$(dir_png "$dir" _cut)
    else
        png=$(dir_png "$dir" "")
    fi
    if [[ -f $png ]]; then
        printf '[%s](%s)' "$title" "$(link_target "$png")"
    else
        printf '%s' "$title"
    fi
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

# One line per table row, sorted, as tab-separated
#   <tag> <dir> <ln Z> <Δ ln Z>
# with tag U for an unconstrained run and C for a constrained one. The
# reference runs get Δ ln Z = 0. A constrained row is left out for a run
# with no mode beyond the 220 and 221 (nothing was cut) when its
# unconstrained row is there.
table_rows() {
    printf '%s\n' "$RECORDS" | awk -F'\t' -v group="$GROUP" '
        BEGIN { OFS = "\t" }
        $2 == "REF" || $2 == "ROW" {
            dir = $3
            if (!(dir in seen)) { seen[dir] = 1; order[++n] = dir }
            lnz[$1, dir] = $4
            dl[$1, dir] = ($2 == "REF") ? "0 (reference)" : $5
        }
        # sort key of a Δ ln Z: "<missing flag>\t<value>"
        function key(d,    parts) {
            if (d == "n/a") return "1\t0"
            split(d, parts, " ")
            return "0\t" (parts[1] + 0)
        }
        END {
            for (i = 1; i <= n; i++) {
                dir = order[i]
                modes = dir
                sub(/-[0-9]*wavelet$/, "", modes)
                sub(/^qnmd?220/, "", modes)
                uncut_only = (modes ~ /^(_221)*$/)
                has_u = (("U", dir) in lnz)
                has_c = (("C", dir) in lnz) && !(uncut_only && has_u)
                pair = has_u ? key(dl["U", dir]) : key(dl["C", dir])
                if (has_u)
                    print (group ? pair : key(dl["U", dir])), i, 0, "U", dir, lnz["U", dir], dl["U", dir]
                if (has_c)
                    print (group ? pair : key(dl["C", dir])), i, 1, "C", dir, lnz["C", dir], dl["C", dir]
            }
        }
    ' | sort -t $'\t' -k1,1n -k2,2gr -k3,3n -k4,4n | cut -f 5-
    return 0
}

# The run directories with results: the qnm220*/qnmd220* directories holding
# at least one .hdf file. These are the runs counted in N_0 and N_lmn.
RESULT_DIRS=()
for d in qnm220*/ qnmd220*/; do
    [[ -d $d ]] || continue
    if compgen -G "${d}*.hdf" > /dev/null; then
        RESULT_DIRS+=("${d%/}")
    fi
done
if [[ ${#RESULT_DIRS[@]} -eq 0 ]]; then
    echo "Warning: no qnm220*/qnmd220* directory here holds an .hdf file, so" \
         "the Bayes factors per mode can't be computed" >&2
fi

# The combined natural-log Bayes factor of one set of runs (k) against
# another (j), for the comparisons in the first argument, one per line as
# space-separated
#   <label> <universe> <numerator> <denominator>
# where <universe> picks the runs considered: "all", or "sub:<m>,<m>,..." for
# the runs whose modes beyond the 220 are all in the list (the 220-only runs
# included); <numerator> is "has:<m>" (runs with mode m), "other" (runs with
# any mode beyond the 220) or "set:<a>/<b>/..." (runs whose modes beyond the
# 220 are exactly one of the comma-separated lists a, b, ..., in any order);
# and <denominator> is "not" (the rest of the universe), "only220" (the
# 220-only runs) or "all" (the whole universe). The second argument picks
# the sets, "U C" for both. Output, one line per comparison and set, sorted
# from highest to lowest ln B, as tab-separated
#   <tag> <label> <ln B ± error or n/a> <N_k> <N_j>
# with tag U for the unconstrained runs and C for the constrained ones. The
# error propagates the ln Z errors through the logsumexps: each run's error
# is weighted by its share of the numerator sum minus its share of the
# denominator sum (it can be in both). A run with no mode beyond the 220 and
# 221 has nothing cut, so where it has no constrained evidence its
# unconstrained evidence is used for the constrained set. Counted runs with
# no evidence in a set are left out of its sums, and reported on stderr if
# the optional third argument is "warn"; a set with no evidence at all (e.g.
# no evidences_cut.txt) gets no rows.
bayes_factors() {
    printf '%s\n' "$RECORDS" | awk -F'\t' -v dirs="${RESULT_DIRS[*]}" \
                                     -v spec="$1" -v sets="$2" -v warn="${3:-}" '
        BEGIN { OFS = "\t" }
        $2 == "REF" || $2 == "ROW" {
            split($4, p, " ")
            lnz[$1, $3] = p[1] + 0
            err[$1, $3] = p[3] + 0
            any[$1] = 1
        }
        # modes beyond the 220 of a directory, e.g.
        # qnmd220_330_210-2wavelet -> 330 210
        function dir_modes(dir, out,    m, n, i, parts) {
            m = dir
            sub(/-[0-9]*wavelet$/, "", m)
            sub(/^qnmd?220/, "", m)
            delete out
            n = split(m, parts, "_")
            for (i = 1; i <= n; i++) if (parts[i] != "") out[parts[i]] = 1
        }
        # whether run i has exactly the modes in the comma-separated list
        function same_modes(i, list,    n, k, parts, c) {
            n = (list == "") ? 0 : split(list, parts, ",")
            for (k = 1; k <= n; k++) if (!has[i, parts[k]]) return 0
            return nmodes[i] == n
        }
        function in_universe(i, u,    n, k, parts, ok, m) {
            if (u == "all") return 1
            sub(/^sub:/, "", u)
            n = split(u, parts, ",")
            for (m in ok) delete ok[m]
            for (k = 1; k <= n; k++) ok[parts[k]] = 1
            for (k = 1; k <= nmodes[i]; k++) if (!(mlist[i, k] in ok)) return 0
            return 1
        }
        function in_num(i, c,    n, k, alts) {
            if (c ~ /^has:/) return has[i, substr(c, 5)] ? 1 : 0
            if (c == "other") return nmodes[i] > 0
            n = split(substr(c, 5), alts, "/")
            for (k = 1; k <= n; k++) if (same_modes(i, alts[k])) return 1
            return 0
        }
        function in_den(i, c, isnum) {
            if (c == "not") return !isnum
            if (c == "only220") return nmodes[i] == 0
            return 1
        }
        END {
            nd = split(dirs, d, " ")
            for (i = 1; i <= nd; i++) {
                dir_modes(d[i], dm)
                nmodes[i] = 0
                uncut_only[i] = 1
                for (m in dm) {
                    has[i, m] = 1
                    mlist[i, ++nmodes[i]] = m
                    if (m != "221") uncut_only[i] = 0
                }
            }
            nc = split(spec, lines, "\n")
            ns = split(sets, tags, " ")
            for (t = 1; t <= ns; t++) {
                tag = tags[t]
                # a set with no evidence file is already warned about above
                if (!(tag in any)) continue
                set = (tag == "C") ? "constrained" : "unconstrained"
                for (c = 1; c <= nc; c++) {
                    if (split(lines[c], f, " ") != 4) continue
                    cnt_k = cnt_j = 0
                    nk = nj = 0
                    sk = sj = 0
                    mk = mj = ""
                    delete x; delete e; delete ink; delete inj
                    nr = 0
                    for (i = 1; i <= nd; i++) {
                        if (!in_universe(i, f[2])) continue
                        isk = in_num(i, f[3])
                        isj = in_den(i, f[4], isk)
                        if (!isk && !isj) continue
                        cnt_k += isk; cnt_j += isj
                        src = tag
                        if (!((tag, d[i]) in lnz) && tag == "C" && uncut_only[i] && (("U", d[i]) in lnz))
                            src = "U"
                        if (!((src, d[i]) in lnz)) {
                            if (warn == "warn" && !((tag, d[i]) in warned)) {
                                warned[tag, d[i]] = 1
                                printf "Warning: %s has an .hdf file but no %s evidence; it is left out of the %s sums\n", \
                                    d[i], set, set > "/dev/stderr"
                            }
                            continue
                        }
                        nr++
                        x[nr] = lnz[src, d[i]]; e[nr] = err[src, d[i]]
                        ink[nr] = isk; inj[nr] = isj
                        if (isk) { nk++; if (mk == "" || x[nr] > mk) mk = x[nr] }
                        if (isj) { nj++; if (mj == "" || x[nr] > mj) mj = x[nr] }
                    }
                    if (nk == 0 || nj == 0) {
                        print 1, 0, tag, f[1], "n/a", cnt_k, cnt_j
                        continue
                    }
                    for (r = 1; r <= nr; r++) {
                        if (ink[r]) sk += exp(x[r] - mk)
                        if (inj[r]) sj += exp(x[r] - mj)
                    }
                    v = 0
                    for (r = 1; r <= nr; r++) {
                        g = (ink[r] ? exp(x[r] - mk) / sk : 0) - (inj[r] ? exp(x[r] - mj) / sj : 0)
                        v += (g * e[r])^2
                    }
                    lnb = (mk + log(sk)) - (mj + log(sj)) + log(cnt_j) - log(cnt_k)
                    print 0, lnb, tag, f[1], sprintf("%.3f ± %.3f", lnb, sqrt(v)), cnt_k, cnt_j
                }
            }
        }
    ' | sort -t $'\t' -k1,1n -k2,2gr -k4,4 | cut -f 3-
    return 0
}

# The comparisons of the three Bayes factor sections (see bayes_factors). The
# first compares every counted run, so only it reports runs with no evidence.
OTHER_MODE_SPEC="other all other only220"
SPECIFIC_MODE_SPEC="330 sub:330,210,221 has:330 not
210 sub:330,210,221 has:210 not
221 sub:330,210,221 has:221 not
440 sub:330,210,440 has:440 not"
PRECESSING_SPEC="precessing all set:210/210,221/210,320 all"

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
    set_name() { if [[ $1 == C ]]; then printf constrained; else printf unconstrained; fi; }
    echo "## Is at least one other mode detectable?"
    echo
    echo 'The natural-log Bayes factor of the $`N_k`$ runs $`k`$ with at least one mode besides the 220 against the $`N_j`$ 220-only runs $`j`$ (qnm220-\*, qnmd220-\*): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$. Rows are sorted by $`\log \mathcal{B}`$.'
    echo
    echo "| Runs | ln B | N_k | N_j |"
    echo "|---|---:|---:|---:|"
    OTHER_MODE=$(bayes_factors "$OTHER_MODE_SPEC" "U C" warn)
    while IFS=$'\t' read -r tag label lnb nk nj; do
        [[ -n $label ]] || continue
        printf '| %s | %s | %s | %s |\n' "$(set_name "$tag")" "$lnb" "$nk" "$nj"
    done <<< "$OTHER_MODE"
    # the set with the higher ln B above (rows are sorted, n/a last); both
    # sets if neither has a ln B
    BEST_SET=$(awk -F'\t' '$3 != "n/a" { print $1; exit }' <<< "$OTHER_MODE")
    N_SETS=$(awk -F'\t' '$3 != "n/a"' <<< "$OTHER_MODE" | grep -c . || true)
    echo
    echo "## Evidences for specific modes"
    echo
    echo 'The natural-log Bayes factor of each mode, $`\log \mathcal{B}_{lmn} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_0 - \log N_{lmn}`$, where the $`N_{lmn}`$ runs $`k`$ contain the mode and the $`N_0`$ runs $`j`$ don'"'"'t. For the 330, 210 and 221, only the runs whose modes beyond the 220 are the 330, 210 and/or 221 are used (the 220-only runs included); for the 440, only the runs whose modes beyond the 220 are the 330, 210 and/or 440.'"$(
        if [[ -n $BEST_SET ]]; then
            if [[ $N_SETS -gt 1 ]]; then
                printf ' Only the %s runs are used, as they have the higher Bayes factor in the table above.' "$(set_name "$BEST_SET")"
            else
                printf ' Only the %s runs are used, as they are the only ones with a Bayes factor in the table above.' "$(set_name "$BEST_SET")"
            fi
        fi)"' Rows are sorted by $`\log \mathcal{B}`$.'
    echo
    echo "| Mode | ln B | N_lmn | N_0 |"
    echo "|---|---:|---:|---:|"
    while IFS=$'\t' read -r tag label lnb nk nj; do
        [[ -n $label ]] || continue
        printf '| %s (%s) | %s | %s | %s |\n' "$label" "$(set_name "$tag")" "$lnb" "$nk" "$nj"
    done <<< "$(bayes_factors "$SPECIFIC_MODE_SPEC" "${BEST_SET:-U C}")"
    echo
    echo "## Is there support for the highly precessing case?"
    echo
    echo 'The natural-log Bayes factor of the $`N_k`$ constrained 220+210, 220+210+221 and 220+210+320 runs $`k`$ (with and without the negative mode) against all $`N_j`$ constrained runs $`j`$ (the runs $`k`$ included): $`\log \mathcal{B} = \text{logsumexp}(\log Z_k) - \text{logsumexp}(\log Z_j) + \log N_j - \log N_k`$.'
    echo
    PRECESSING=$(bayes_factors "$PRECESSING_SPEC" "C")
    if [[ -n $PRECESSING ]]; then
        IFS=$'\t' read -r tag label lnb nk nj <<< "$PRECESSING"
        if [[ $lnb == n/a ]]; then
            printf '$`\\log \\mathcal{B}`$ is not available, with $`N_k = %s`$ and $`N_j = %s`$.\n' "$nk" "$nj"
        else
            printf '$`\\log \\mathcal{B} = %s`$, with $`N_k = %s`$ and $`N_j = %s`$.\n' "${lnb/ ± / \\pm }" "$nk" "$nj"
        fi
    else
        echo "No constrained evidences were found."
    fi
    echo
    echo "## Log evidence"
    echo
    echo "Δ ln Z is each run's log evidence minus that of the matching 220-only run"
    echo "(the natural-log Bayes factor against the 220-only model). The"
    echo "constrained rows are from the posterior_cut.hdf files: the posteriors cut"
    echo "on the intrinsic amplitudes ringdown__amp<lmn> (all modes but 220 and 221),"
    echo "with their evidences corrected for the restricted prior (each file's"
    echo "evidence_cut_constraint attribute records its cut). Runs with no mode"
    echo "beyond the 220 and 221 have no cut, so they appear only once."
    if [[ $GROUP -eq 1 ]]; then
        echo "Each constrained row follows its unconstrained run; the pairs are sorted"
        echo "by the unconstrained Δ ln Z."
    else
        echo "Rows are sorted by Δ ln Z."
    fi
    echo
    echo "| Run | ln Z | Δ ln Z |"
    echo "|---|---:|---:|"
    while IFS=$'\t' read -r tag dir lnz diff; do
        [[ -n $dir ]] || continue
        printf '| %s | %s | %s |\n' "$(linked_title "$dir" "$tag")" "$lnz" "$diff"
    done <<< "$(table_rows)"

    if grep -qE $'^[UC]\tSKIP' <<< "$RECORDS"; then
        echo
        echo "### Skipped runs"
        echo
        while IFS=$'\t' read -r tag kind message; do
            if [[ $kind == SKIP ]]; then
                if [[ $tag == C ]]; then
                    echo "- constrained: $message"
                else
                    echo "- $message"
                fi
            fi
        done <<< "$RECORDS"
    fi
} > "$OUTPUT_FILE"

echo "Wrote $OUTPUT_FILE"
