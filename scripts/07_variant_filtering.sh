#!/bin/bash
source config/config.sh
gatk SelectVariants -R $REF -V $VARIANT_DIR/raw.vcf --select-type SNP -O $VARIANT_DIR/snps.vcf
gatk SelectVariants -R $REF -V $VARIANT_DIR/raw.vcf --select-type INDEL -O $VARIANT_DIR/indels.vcf
gatk VariantFiltration -R $REF -V $VARIANT_DIR/raw.vcf -O $VARIANT_DIR/filtered.vcf --filter-name "LOW_QUAL" --filter-expression "QUAL < 30"
grep "PASS" $VARIANT_DIR/filtered.vcf > $VARIANT_DIR/high_quality.vcf
