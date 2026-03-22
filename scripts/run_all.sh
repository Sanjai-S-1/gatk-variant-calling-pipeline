#!/bin/bash
bash scripts/00_download_data.sh
bash scripts/01_qc.sh
bash scripts/02_reference_index.sh
bash scripts/03_alignment.sh
bash scripts/04_post_alignment.sh
bash scripts/05_bqsr.sh
bash scripts/06_variant_calling.sh
bash scripts/07_variant_filtering.sh
bash scripts/08_annotation.sh
