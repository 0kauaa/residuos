#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

echo "procurando pelos dados em vídeo..."
mkdir -p ./videos

echo "baixando dados de ZeroWaste (1/4)..."
wget -O ./videos/ZeroWaste.zip "https://zenodo.org/records/6412647/files/zerowaste-s-parts.zip?download=1"

echo "baixando dados de SortWaste (2/4)..."
wget -O ./videos/SortWaste.zip https://sortwaste.di.ubi.pt/datasets/dataset.zip

echo "baixando dados de ScanYourTrash (3/4)..."
wget -O ./videos/ScanYourTrash.zip "https://zenodo.org/records/18768641/files/part_scanyourtrash_mobile-video.v4-part_scanyourtrash_mobile-video_v1.yolov11.zip?download=1"

echo "baixando dados de RoLID-11K (4/4)..."
gdown --folder https://drive.google.com/drive/folders/1aPPW76js_JKdx_9SF0tioxjs17sLbOn- -O ./videos/RoLID-11K

echo "feito."
