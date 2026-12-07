#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
VID_DIR="$DATA_DIR/videos"

download() {
    local url="$1"
    local file="$2"
    local expected="$3"
    local resume="$4"

    if [ -f "$file" ] && [ "$(stat -c%s "$file")" -eq "$expected" ]; then
        echo "já baixado: $file"
        return 0
    fi

    if [ "$resume" = "1" ]; then
        wget -c --tries=3 --timeout=60 -O "$file" "$url"
    else
        wget --tries=3 --timeout=60 -O "$file" "$url"
    fi

    if [ "${SKIP_SIZE_CHECK:-0}" != "1" ]; then
        local actual
        actual="$(stat -c%s "$file")"
        if [ "$actual" -ne "$expected" ]; then
            echo "erro: $file tem $actual bytes; esperado $expected" >&2
            return 1
        fi
    fi
}

echo "procurando pelos dados em vídeo..."
mkdir -p "$VID_DIR"

echo "baixando dados de ZeroWaste (1/4)..."
download "https://zenodo.org/records/6412647/files/zerowaste-f-final.zip?download=1" "$VID_DIR/ZeroWaste.zip" 7518242799 0

echo "baixando dados de SortWaste (2/4)..."
download "https://sortwaste.di.ubi.pt/datasets/dataset.zip" "$VID_DIR/SortWaste.zip" 12424077429 1

echo "baixando dados de ScanYourTrash (3/4)..."
download "https://zenodo.org/records/18768641/files/part_scanyourtrash_mobile-video.v4-part_scanyourtrash_mobile-video_v1.yolov11.zip?download=1" "$VID_DIR/ScanYourTrash.zip" 28176921 1

echo "baixando dados de RoLID-11K (4/4)..."
gdown --folder https://drive.google.com/drive/folders/1aPPW76js_JKdx_9SF0tioxjs17sLbOn- -O "$VID_DIR/RoLID-11K"

echo "feito."
