#!/bin/bash
source config/config.sh
mkdir -p $VARIANT_DIR
gatk HaplotypeCaller -R $REF -I $RECAL_DIR/${SAMPLE}_recal.bam -O $VARIANT_DIR/raw.vcf
