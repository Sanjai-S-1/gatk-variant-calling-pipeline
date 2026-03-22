#!/bin/bash
source config/config.sh
mkdir -p $QC_DIR
fastqc $R1 $R2 -o $QC_DIR
multiqc $QC_DIR -o $QC_DIR
