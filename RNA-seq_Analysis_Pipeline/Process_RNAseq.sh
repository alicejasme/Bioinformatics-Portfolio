#!/bin/bash
# Pipeline for RNA-seq Alignment using STAR
# Create index directory

mkdir -p chr1_hg38_index


# Making sure of all the files are downloaded
ls -al ./

# Generate Genome Index
STAR --runThreadN 2 \
--runMode genomeGenerate \
--genomeDir chr1_hg38_index \
--genomeFastaFiles Hg38_chr1.fasta \
--sjdbGTFfile Hg38_chr1.gff3 \
--sjdbOverhang 62 \
--genomeSAindexNbases 12

# Checking the output folder of the index files
ls -al chr1_hg38_index/

# Create folder for alignment outputs
mkdir -p star_output/

# unzip the reads star doesnt like gzipped files!!
#gunzip SRR1039512sub_*.fastq.gz

# Increase the process limits
ulimit -n 1000

# Aligning reads (FastQ to BAM)
STAR --genomeDir hg38_index/ \
--runThreadN 6 \
--readFilesIn reads_1.fastq reads_2.fastq \
--outSAMtype BAM SortedByCoordinate \
--outFileNamePrefix star_output/

#check the outputs folder
ls -al star_output/

# Index the alignment file for visualization
samtools index star_output/Aligned.sortedByCoord.out.bam

#bash Process_RNAseq.sh

# igv

