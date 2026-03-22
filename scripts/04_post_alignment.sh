#!/bin/bash
source config/config.sh
gatk MarkDuplicates -I $ALIGN_DIR/${SAMPLE}_sorted.bam -O $ALIGN_DIR/${SAMPLE}_dedup.bam -M $ALIGN_DIR/metrics.txt
samtools index $ALIGN_DIR/${SAMPLE}_dedup.bam
