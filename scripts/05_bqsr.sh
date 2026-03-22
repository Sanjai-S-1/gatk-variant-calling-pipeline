#!/bin/bash
source config/config.sh
mkdir -p $RECAL_DIR
gatk BaseRecalibrator -R $REF -I $ALIGN_DIR/${SAMPLE}_dedup.bam --known-sites $DBSNP -O $RECAL_DIR/recal.table
gatk ApplyBQSR -R $REF -I $ALIGN_DIR/${SAMPLE}_dedup.bam --bqsr-recal-file $RECAL_DIR/recal.table -O $RECAL_DIR/${SAMPLE}_recal.bam
