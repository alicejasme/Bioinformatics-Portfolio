#!/bin/bash
# Automated pipeline for sequence quality control, alignment, and variant calling.
# Tools: FastQC, Bowtie2, Samtools, BCFtools

# Defining the input files
FASTQ_FILE="sample_reads.fastq"
REF_GENOME="reference/genome.fa"
OUTPUT_NAME="analysis_results"

# Step -1- Quality Control
fastqc $FASTQ_FILE -o qc_outputs/

# Step -2- Reference Indexing and Alignment
bowtie2-build $REF_GENOME reference/index
bowtie2 -x reference/index -U $FASTQ_FILE -S ${OUTPUT_NAME}.sam

# Step -3- Format Conversion and Sorting
samtools view -b ${OUTPUT_NAME}.sam > ${OUTPUT_NAME}.bam
samtools sort ${OUTPUT_NAME}.bam -o ${OUTPUT_NAME}.sorted.bam
samtools index ${OUTPUT_NAME}.sorted.bam

# Step -4- Variant Calling
bcftools mpileup -f $REF_GENOME ${OUTPUT_NAME}.sorted.bam | bcftools call -mv -Ov -o ${OUTPUT_NAME}_variants.vcf

echo "Pipeline completed successfully!"
