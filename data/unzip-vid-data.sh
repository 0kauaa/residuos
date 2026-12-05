#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

while find ./videos -type f -name '*.zip' -print -quit | grep -q .; do
    while IFS= read -r -d '' zip; do
        unzip -o "$zip" -d "$(dirname "$zip")"
        rm -f "$zip"
    done < <(find ./videos -type f -name '*.zip' -print0)
done
