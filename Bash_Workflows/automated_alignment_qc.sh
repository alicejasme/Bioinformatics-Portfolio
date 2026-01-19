#!/usr/bin/env bash
# Workflow for quality check and sequence alignment.
# Demonstrates the use of variables and directory management in Bash.

FASTQ1="$1"
FASTQ2="$2"
REFERENCE="$3"

mkdir -p fastqc_results
fastqc "$FASTQ1" "$FASTQ2" -o fastqc_results/

# Build index and perform paired-end alignment
bowtie2-build "$REFERENCE" ref_index
bowtie2 -x ref_index -1 "$FASTQ1" -2 "$FASTQ2" -S alignment_output.sam