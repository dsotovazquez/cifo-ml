#!/bin/bash

#!/bin/bash
set -euo pipefail

SOURCE_DIR="skin-cancer"
S3_DEST="s3://xs-tf-euw1-saga-training-raw-df-dev/use_cases/skin-cancer"
IMAGES_PER_FOLDER=4

# Primero subimos el CSV.
aws s3 cp \
  "${SOURCE_DIR}/metadata.csv" \
  "${S3_DEST}/metadata.csv" \
  --content-type text/csv

# Subimos hasta cuatro imágenes de cada carpeta anidada.
for folder in imgs_part_1 imgs_part_2 imgs_part_3; do
  local_dir="${SOURCE_DIR}/${folder}/${folder}"

  if [[ ! -d "$local_dir" ]]; then
    echo "Carpeta no encontrada: ${local_dir}" >&2
    exit 1
  fi

  count=0

  for image in "${local_dir}/"*.png; do
    [[ -f "$image" ]] || continue

    aws s3 cp \
      "$image" \
      "${S3_DEST}/${folder}/$(basename "$image")"

    count=$((count + 1))

    if [[ "$count" -ge "$IMAGES_PER_FOLDER" ]]; then
      break
    fi
  done

  echo "${folder}: ${count} imágenes subidas."
done

aws s3 ls --recursive "${S3_DEST}/"
