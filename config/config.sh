#!/bin/bash
SAMPLE="SRR062634"
THREADS=4

READS_DIR="data/reads"
REF_DIR="data/reference"
KNOWN_SITES_DIR="data/known_sites"

RESULTS_DIR="results"
ALIGN_DIR="$RESULTS_DIR/alignment"
VARIANT_DIR="$RESULTS_DIR/variants"
QC_DIR="$RESULTS_DIR/qc"
ANNOTATION_DIR="$RESULTS_DIR/annotation"
RECAL_DIR="$RESULTS_DIR/recalibration"

REF="$REF_DIR/Homo_sapiens_assembly19.fasta"
DBSNP="$KNOWN_SITES_DIR/dbsnp_138.b37.vcf.gz"

R1="$READS_DIR/${SAMPLE}_1.filt.fastq.gz"
R2="$READS_DIR/${SAMPLE}_2.filt.fastq.gz"
