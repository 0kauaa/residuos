#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"
export KAGGLE_CONFIG_DIR="$PWD/.kaggle"

echo "procurando pelos dados em imagem..."
mkdir -p ./images

echo "baixando dados de TrashNet (1/4)..."
wget -O ./images/TrashNet.zip https://raw.githubusercontent.com/garythung/trashnet/refs/heads/master/data/dataset-resized.zip

echo "baixando dados de GDv2 (2/4)..."
kaggle datasets download -d sumn2u/garbage-classification-v2 -p ./images/ -o

echo "baixando dados de RecycleNet (3/4)..."
git clone --depth 1 --filter=blob:none --sparse https://github.com/sangminwoo/RecycleNet.git
cd RecycleNet
git sparse-checkout set data/dataset-resized
zip -r ../images/RecycleNet.zip data/dataset-resized/
cd ..
rm -rf RecycleNet

echo "baixando dados de CleanedDataset (4/4)..."
roboflow --api-key rf_fg582t2giCNTQ4m3PPsAseWhGMT2 download roboflow-ngkro/cleaneddataset/5 -f yolov8 -l ./images/

echo "feito."

