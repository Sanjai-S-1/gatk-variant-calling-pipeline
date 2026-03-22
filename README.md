# GATK Germline Variant Calling Pipeline

## Overview
This project implements a reproducible germline variant calling pipeline using GATK best practices. The workflow processes paired-end FASTQ files through quality control, alignment, post-processing, variant calling, filtering, and functional annotation.

---

## Workflow

1. Data download (FASTQ, reference genome, known sites)
2. Quality control (FastQC, MultiQC)
3. Reference genome indexing (BWA, Samtools, GATK)
4. Alignment (BWA-MEM)
5. Post-alignment processing
   - Sorting
   - Marking duplicates
6. Base Quality Score Recalibration (BQSR)
7. Variant calling (GATK HaplotypeCaller)
8. Variant filtering
9. Variant annotation (snpEff)

---
