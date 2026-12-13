#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
VID_DIR="$DATA_DIR/videos"

export KAGGLE_CONFIG_DIR="$DATA_DIR/.kaggle"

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

echo "baixando dados de WaRP..."
kaggle datasets download -d parohod/warp-waste-recycling-plant-dataset -p "$VID_DIR" -o
if [ -f "$VID_DIR/warp-waste-recycling-plant-dataset.zip" ]; then
    mv -f "$VID_DIR/warp-waste-recycling-plant-dataset.zip" "$VID_DIR/WaRP.zip"
fi
if [ ! -f "$VID_DIR/WaRP.zip" ]; then
    echo "erro: WaRP.zip não foi encontrado após o download" >&2
    exit 1
fi

echo "baixando dados de ScanYourTrash..."
download "https://zenodo.org/records/18768641/files/part_scanyourtrash_mobile-video.v4-part_scanyourtrash_mobile-video_v1.yolov11.zip?download=1" "$VID_DIR/ScanYourTrash.zip" 28176921 1

echo "feito."
