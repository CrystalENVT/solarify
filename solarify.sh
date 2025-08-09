#!/usr/bin/env bash

if ! command -v convert >/dev/null 2>&1; then
    echo "This script needs imagemagick installed in order to work. Exiting..."
    exit 1
fi

ORIGINAL_IMAGE="${1}"

PATH_TO_ORIGINAL_IMAGE=$(dirname "${ORIGINAL_IMAGE}")

FILENAME=$(basename -- "${ORIGINAL_IMAGE}")
EXTENSION="${FILENAME##*.}"
BASE_FILENAME="${FILENAME%.*}"

OUTPUT_FILE="${PATH_TO_ORIGINAL_IMAGE}/${BASE_FILENAME}_solarized.${EXTENSION}"

convert "${ORIGINAL_IMAGE}" \
    -dither Floyd-Steinberg \
    -remap palette.png \
    "${OUTPUT_FILE}"
