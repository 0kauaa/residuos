#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
SRC_DIR="$DATA_DIR/videos"
ARCHIVE_DIR="$DATA_DIR/_zips/videos"

mkdir -p "$SRC_DIR" "$ARCHIVE_DIR"

unzip_opts=(-qq -o)
if [ -n "${ZEROWASTE_ZIP_PASSWORD:-}" ]; then
    unzip_opts+=(-P "$ZEROWASTE_ZIP_PASSWORD")
fi

while find "$SRC_DIR" -type f -name '*.zip' -print -quit | grep -q .; do
    while IFS= read -r -d '' zip; do
        unzip "${unzip_opts[@]}" -t "$zip"
        unzip "${unzip_opts[@]}" "$zip" -d "$(dirname "$zip")"
        mv -f "$zip" "$ARCHIVE_DIR/"
    done < <(find "$SRC_DIR" -type f -name '*.zip' -print0)
done
