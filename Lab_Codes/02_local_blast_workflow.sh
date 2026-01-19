#!/bin/bash
# MY BIOINFORMATICS LAB NOTES - LAB 06: LOCAL BLAST WORKFLOW
# This script combines data preparation notes with an automated execution logic.

# ==========================================
# PART 1: DATA PREPARATION & MANUAL COMMANDS
# ==========================================

# 1. Environment Setup
# conda create --name bfblab
# conda activate bfblab

# 2. Data Retrieval (Reference: NCBI)
# wget ftp://ftp.ncbi.nih.gov/refseq/H_sapiens/mRNA_Prot/human.1.protein.faa.gz
# gunzip *.gz                      # Unzip the compressed FASTA files
# head human.1.protein.faa         # Preview data

# 3. Basic BLAST Commands (Reference)
# makeblastdb -in human.1.protein.faa -dbtype prot -out human_prot_db
# blastp -db human_prot_db -query query.fa -outfmt 6 -evalue 1e-6

# ==========================================
# PART 2: AUTOMATED SCRIPT LOGIC
# ==========================================
# Usage: bash 02_local_blast_workflow.sh [database_name] [query_file]

PROTEIN_DB=$1
TARGET_QUERY=$2

# Check if arguments are provided
if [ -z "$PROTEIN_DB" ] || [ -z "$TARGET_QUERY" ]; then
    echo "Usage: $0 <database_name> <query_file>"
    echo "Example: $0 human_prot_db my_gene.fasta"
    exit 1
fi

echo "--- Starting Automated BLAST Pipeline ---"

# Step A: Check if Database Index Exists
if [[ -f "${PROTEIN_DB}.pin" ]]; then
    echo "Database index found. Proceeding..."
else
    echo "Index not found! Creating database from source..."
    # Assuming the source file has the same name as DB base name for this demo
    makeblastdb -in "${PROTEIN_DB}.faa" -dbtype prot -out "$PROTEIN_DB"
fi

# Step B: Run BLASTP with Tabular Output
echo "Running BLASTP..."
blastp -db "$PROTEIN_DB" \
       -query "$TARGET_QUERY" \
       -outfmt 6 \
       -evalue 1e-6 \
       -out "${TARGET_QUERY}_results.txt"

echo "Done! Results saved to ${TARGET_QUERY}_results.txt"
