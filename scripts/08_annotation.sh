#!/bin/bash
source config/config.sh
mkdir -p $ANNOTATION_DIR
snpEff download GRCh37.75
snpEff GRCh37.75 $VARIANT_DIR/high_quality.vcf > $ANNOTATION_DIR/annotated.vcf
