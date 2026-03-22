#!/bin/bash
source config/config.sh
samtools faidx $REF
gatk CreateSequenceDictionary -R $REF -O ${REF%.fasta}.dict
bwa index $REF
