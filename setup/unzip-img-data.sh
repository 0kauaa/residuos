#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
SRC_DIR="$DATA_DIR/images"
ARCHIVE_DIR="$DATA_DIR/_zips/images"

mkdir -p "$SRC_DIR" "$ARCHIVE_DIR"

while find "$SRC_DIR" -type f -name '*.zip' -print -quit | grep -q .; do
    while IFS= read -r -d '' zip; do
        unzip -tqq "$zip"
        unzip -qq -o "$zip" -d "$(dirname "$zip")"
        mv -f "$zip" "$ARCHIVE_DIR/"
    done < <(find "$SRC_DIR" -type f -name '*.zip' -print0)
done
