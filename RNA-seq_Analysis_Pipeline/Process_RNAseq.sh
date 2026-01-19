#!/bin/bash
# RNA-SEQ WORKFLOW
# Pipeline: Indexing -> Alignment (STAR) -> Quantification (HTSeq)

# 1- Environment Setup
# Create and activate the specific environment with STAR, Samtools, and HTSeq
# conda create -n bfblab2 -c bioconda igv star samtools htseq
# conda activate bfblab2

# 2- Prepare Directories
# Create folders to keep genome indices and alignment outputs organized
mkdir chr1_hg38_index
mkdir starTest

# 3- Generate Genome Index
# STAR needs a genome index before aligning. 
# We use the specific overhang (62) for read length optimization.
STAR --runThreadN 2 \
--runMode genomeGenerate \
--genomeDir chr1_hg38_index \
--genomeFastaFiles Hg38_chr1.fasta \
--sjdbGTFfile Hg38_chr1.gff3 \
--sjdbOverhang 62 \
--genomeSAindexNbases 12

# 4- Align Reads to Genome
# Unzip the reads first because STAR prefers uncompressed FASTQ
gunzip SRR1039512sub_*.fastq.gz

# Increase system limits to avoid file read errors
ulimit -n 1000

# Run the alignment (Map reads to the indexed genome)
# Outputs a BAM file sorted by coordinate (easier for downstream analysis)
STAR --genomeDir chr1_hg38_index/ \
--runThreadN 6 \
--readFilesIn SRR1039512sub_1.fastq SRR1039512sub_2.fastq \
--outFileNamePrefix starTest/ \
--outSAMtype BAM SortedByCoordinate

# 5- Index the BAM File
# Indexing allows for fast random access, required for visualization in IGV
samtools index starTest/Aligned.sortedByCoord.out.bam

# (Optional) Visualization
# Open IGV to visually inspect coverage: 
# igv &

# 6- Quantification (Counting Reads)
# Count how many reads map to each gene using HTSeq
# -i gene_name: Use gene names as identifiers in the output
htseq-count -i gene_name \
-f bam starTest/Aligned.sortedByCoord.out.bam \
RNAseqTutorial_1_data/Hg38_chr1_exons.gtf > SRR1039512.counts

# 7- Check Results
# Inspect the final counts file
less SRR1039512.counts
