#!/bin/bash
# Quantification of aligned reads using HTSeq-count.
# This step is critical for downstream differential expression analysis.

BAM_FILE="star_output/Aligned.sortedByCoord.out.bam"
GTF_ANNOTATION="annotations/human_genome_exons.gtf"

htseq-count -i gene_name \
-f bam $BAM_FILE \
$GTF_ANNOTATION > gene_counts.txt

echo "Quantification complete. Output: gene_counts.txt"