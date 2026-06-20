#!/bin/sh
set -u

if [ $# -lt 2 ]; then
    echo "Usage: writer.sh <writefile> <writestr>" >&2
    exit 1
fi

writefile="$1"
writestr="$2"

dir=$(dirname "$writefile")

mkdir -p "$dir" || { echo "Could not create directory $dir" >&2; exit 1; }

echo "$writestr" > "$writefile" || { echo "Could not write to file $writefile" >&2; exit 1; }

if [ ! -f "$writefile" ]; then
    echo "Could not create file $writefile" >&2
    exit 1
fi

exit 0
