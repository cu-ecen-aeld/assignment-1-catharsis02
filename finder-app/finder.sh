#!/bin/sh
set -u

if [ $# -lt 2 ]; then
    echo "Usage: finder.sh <filesdir> <searchstr>" >&2
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]; then
    echo "$filesdir is not a directory" >&2
    exit 1
fi

num_files=$(find "$filesdir" -type f | wc -l)

# Count matching lines; suppress grep exit errors
matches=$(grep -R -F --line-number "$searchstr" "$filesdir" 2>/dev/null | wc -l)

printf "The number of files are %d and the number of matching lines are %d" "$num_files" "$matches"

exit 0
