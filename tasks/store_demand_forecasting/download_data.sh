#!/usr/bin/env bash
# Downloads FreshRetailNet-50K (CC BY 4.0, about 115 MB) into ./data next to this script.
set -euo pipefail

revision=c374e85975c82816c495acfa904cc55ab14a47d3
base="https://huggingface.co/datasets/Dingdong-Inc/FreshRetailNet-50K/resolve/$revision/data"
dest="$(cd "$(dirname "$0")" && pwd)/data"

mkdir -p "$dest"
for split in train eval; do
    curl --fail --location --output "$dest/$split.parquet" "$base/$split.parquet"
done
