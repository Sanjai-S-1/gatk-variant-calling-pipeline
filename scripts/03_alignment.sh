#!/bin/bash
source config/config.sh
mkdir -p $ALIGN_DIR
RG="@RG\tID:${SAMPLE}\tPL:ILLUMINA\tSM:${SAMPLE}"
bwa mem -t $THREADS -R $RG $REF $R1 $R2 | samtools view -b | samtools sort -o $ALIGN_DIR/${SAMPLE}_sorted.bam
samtools index $ALIGN_DIR/${SAMPLE}_sorted.bam
