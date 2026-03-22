#!/bin/bash
source config/config.sh
mkdir -p $READS_DIR $REF_DIR $KNOWN_SITES_DIR
aria2c -x 8 -s 8 -d $READS_DIR ftp://ftp-trace.ncbi.nih.gov/1000genomes/ftp/phase3/data/HG00096/sequence_read/${SAMPLE}_1.filt.fastq.gz
aria2c -x 8 -s 8 -d $READS_DIR ftp://ftp-trace.ncbi.nih.gov/1000genomes/ftp/phase3/data/HG00096/sequence_read/${SAMPLE}_2.filt.fastq.gz
aria2c -x 8 -s 8 -d $REF_DIR https://storage.googleapis.com/gcp-public-data--broad-references/hg19/v0/Homo_sapiens_assembly19.fasta
aria2c -x 8 -s 8 -d $KNOWN_SITES_DIR https://storage.googleapis.com/gcp-public-data--broad-references/hg19/v0/dbsnp_138.b37.vcf.gz
aria2c -x 8 -s 8 -d $KNOWN_SITES_DIR https://storage.googleapis.com/gcp-public-data--broad-references/hg19/v0/dbsnp_138.b37.vcf.gz.tbi
