#!/bin/bash
# MY LAB NOTES - VARIANT CALLING WORKFLOW
# Workflow: Install tools -> Call variants (mpileup) -> Filter VCF

# 1- Environment Setup
# Activate the specific environment for the lab
conda activate dablab

# 2- Install Tools
# Install bcftools for variant calling and necessary dependencies
conda install -c bioconda bcftools
conda install -c conda-forge -c bioconda libdeflate=1.0

# 3- Data Preparation (Download files if missing)
# (.bam and .bai files are downloaded from the provided drive links)
# Reference genome path: bowtie2-2.4.4/example/reference/lambda_virus.fa

# 4- Variant Calling Pipeline
# Step A: 'mpileup' generates genotype likelihoods based on coverage
# Step B: 'call' makes the actual SNP/indel calls
# Flags: -m (default calling), -v (variants only), -Ov (output VCF), --ploidy 1 (virus)


bcftools mpileup -f bowtie2-2.4.4/example/reference/lambda_virus.fa virus.align.sorted.bam | \
bcftools call -mv -Ov --ploidy 1 -o lambda_virus.vcf

# 5- Inspecting Results
# View the raw VCF file to understand the structure
less lambda_virus.vcf

# View only the first 6 columns (CHROM, POS, ID, REF, ALT, QUAL) to simplify output
cut -f1-6 lambda_virus.vcf | less

# 6- Filtering Variants by Quality
# Filter variants with a Quality Score (QUAL) >= 20
bcftools view -i '%QUAL>=20' lambda_virus.vcf

# Count how many variants remain after filtering for QUAL >= 30 (excluding header lines)
bcftools view -i '%QUAL>=30' lambda_virus.vcf | cut -f1-6 | grep -v "#" | wc -l

# 7- Statistics
# Generate stats for high-quality variants (QUAL >= 20)
bcftools view -i '%QUAL>=20' lambda_virus.vcf | bcftools stats

# specifically check the Transition/Transversion (Ts/Tv) ratio
bcftools view -i '%QUAL>=20' lambda_virus.vcf | bcftools stats | grep TSTV
