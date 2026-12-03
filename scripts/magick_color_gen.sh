#!/bin/bash

usage() {
    echo "Usage: $0 <color> <size>"
    echo "Example: $0 ff0000 256"
}

if [[ $# -ne 2 ]]; then
    usage
    exit 1
fi

COLOR=${1#\#}  # Allow either "ff0000" or "#ff0000"
SIZE=$2
OUTPUT="${COLOR}_${SIZE}.png"

if magick -size "${SIZE}x${SIZE}" "xc:#${COLOR}" "$OUTPUT"; then
    echo "Created $OUTPUT"
else
    echo "error" >&2
    exit 1
fi

