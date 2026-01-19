#!/bin/bash
# MY BIOINFORMATICS LAB NOTES AUTOMATING LOCAL BLAST
# Focusing on script logic, environment control, and database indexing.

# 1- Database Creation
# Before running the automated script, the database must be indexed.
# -in: input FASTA, -dbtype: prot for proteins, -out: database name
makeblastdb -in human.1.protein.faa -dbtype prot -out human_prot_db

# 2- Automated BLAST Script Logic (Run_BLAST.sh)
# How to automate the search with error checking.

# Step A: Take arguments from the command line
# Usage: bash Run_BLAST.sh [db_name] [query_file]
protein_database=$1
target_query=$2

# Step B: Index Check
# Checking if the database index file (.pin) exists before starting.
if [[ -f "${protein_database}.pin" ]]; then
    
    # Step C: Environment Activation
    # Ensuring the correct bioinformatics environment is active.
    source /usr/local/anaconda3/etc/profile.d/conda.sh
    conda activate bfbBLAST
    
    # Step D: Execution
    # Running protein-protein BLAST (blastp)
    blastp -db $protein_database -query $target_query
    
else
    # Error handling if the database is missing or not indexed
    echo "Error: Database file not found or not indexed!"
fi

# Example Usage:
# How I run this in the terminal:
# bash Run_BLAST.sh human_prot_db my_unknown_protein.fasta
