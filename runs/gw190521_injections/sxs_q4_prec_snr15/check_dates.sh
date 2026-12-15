#!/usr/bin/env bash
# Print when the HDF file in each subdirectory was last modified.
#
# Loops over every directory directly inside the parent directory, finds the
# .hdf file(s) in it and prints the modification date the way `ls -la` shows
# it (e.g. "Nov  8 14:03", or "Nov  8  2025" for files older than ~6 months).
# Directories without an .hdf file are skipped.
#
# Usage: ./hdf_dates.sh [parent_dir]
#   parent_dir  default: the current directory
set -euo pipefail

PARENT=${1:-.}
if [[ ! -d $PARENT ]]; then
    echo "Error: '$PARENT' is not a directory" >&2
    exit 1
fi

# LC_ALL=C keeps the "Mon DD HH:MM" date format of ls the same on every system.
export LC_ALL=C

SKIPPED=()
found_dir=0
for dir in "$PARENT"/*/; do
    [[ -d $dir ]] || continue
    found_dir=1
    dir=${dir%/}
    name=${dir##*/}

    files=("$dir"/*.hdf)
    if [[ ! -f ${files[0]} ]]; then
        SKIPPED+=("$name")
        continue
    fi

    for f in "${files[@]}"; do
        # Fields 6-8 of `ls -la` are the month, day and time (or year).
        date=$(ls -la "$f" | awk '{print $6, $7, $8}')
        printf '%-30s %-14s %s\n' "$name" "$date" "${f##*/}"
    done
done

if [[ $found_dir -eq 0 ]]; then
    echo "No directories found in '$PARENT'" >&2
    exit 1
fi
if [[ ${#SKIPPED[@]} -gt 0 ]]; then
    echo "Skipped (no .hdf file): ${SKIPPED[*]}"
fi
