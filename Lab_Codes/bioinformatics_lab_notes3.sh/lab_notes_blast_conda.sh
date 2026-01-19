#!/bin/bash
# MY BIOINFORMATICS LAB NOTES LOCAL BLAST & CONDA

# 1- Environment Management
# Creating a dedicated environment for bioinformatics tools

conda create --name bfblab          # Create a new conda environment
conda activate bfblab               # Activate the environment to use tools

# 2- Data Retrieval & Preparation
# Fetching protein sequences from NCBI FTP servers
wget ftp://ftp.ncbi.nih.gov/refseq/H_sapiens/mRNA_Prot/human.1.protein.faa.gz
gunzip *.gz                         # Unzip the compressed FASTA files
head human.1.protein.faa            # Preview the first few lines of the data

# 3- Database Management
# Merging multiple FASTA files if necessary
cat file1.fa file2.fa > merged.fa   # Combine files into one for database creation

# Creating a local BLAST database
# -in: input file, -dbtype: type of sequences (prot/nucl), -out: database name
makeblastdb -in human.1.protein.faa -dbtype prot -out human_prot_db

# 4- Running Local BLAST
# Comparing a query sequence against the local database
# -query: your unknown sequence, -db: the database you created
blastp -db human_prot_db -query query_fasta.fa

# Customizing output format (outfmt 6 = Tabular format)
blastp -db human_prot_db -query query_fasta.fa -outfmt 6

# Using E-value threshold to filter results
blastp -db human_prot_db -query query_fasta.fa -outfmt 6 -evalue 1e-6
