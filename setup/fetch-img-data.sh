#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd -P)"
DATA_DIR="$ROOT_DIR/data"
IMG_DIR="$DATA_DIR/images"

export KAGGLE_CONFIG_DIR="$DATA_DIR/.kaggle"

echo "procurando pelos dados em imagem..."
mkdir -p "$IMG_DIR"

echo "baixando dados de TrashNet (1/4)..."
wget -c --tries=3 --timeout=60 -O "$IMG_DIR/TrashNet.zip" https://raw.githubusercontent.com/garythung/trashnet/refs/heads/master/data/dataset-resized.zip

echo "baixando dados de GDv2 (2/4)..."
kaggle datasets download -d sumn2u/garbage-classification-v2 -p "$IMG_DIR" -o

echo "baixando dados de RecycleNet (3/4)..."
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
git clone --depth 1 --filter=blob:none --sparse https://github.com/sangminwoo/RecycleNet.git "$tmp_dir/RecycleNet"
git -C "$tmp_dir/RecycleNet" sparse-checkout set data/dataset-resized
( cd "$tmp_dir/RecycleNet" && zip -qr "$IMG_DIR/RecycleNet.zip" data/dataset-resized/ )

echo "baixando dados de CleanedDataset (4/4)..."
roboflow --api-key rf_fg582t2giCNTQ4m3PPsAseWhGMT2 download roboflow-ngkro/cleaneddataset/5 -f yolov8 -l "$IMG_DIR"

echo "feito."
