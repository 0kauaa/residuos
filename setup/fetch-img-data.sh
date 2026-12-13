#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
IMG_DIR="$DATA_DIR/images"

export KAGGLE_CONFIG_DIR="$DATA_DIR/.kaggle"

echo "procurando pelos dados em imagem..."
mkdir -p "$IMG_DIR"

echo "baixando dados de TrashNet..."
wget -c --tries=3 --timeout=60 -O "$IMG_DIR/TrashNet.zip" https://raw.githubusercontent.com/garythung/trashnet/refs/heads/master/data/dataset-resized.zip

echo "baixando dados de GDv2..."
kaggle datasets download -d sumn2u/garbage-classification-v2 -p "$IMG_DIR" -o
if [ -f "$IMG_DIR/garbage-classification-v2.zip" ]; then
    mv -f "$IMG_DIR/garbage-classification-v2.zip" "$IMG_DIR/GDv2.zip"
fi

echo "feito."
