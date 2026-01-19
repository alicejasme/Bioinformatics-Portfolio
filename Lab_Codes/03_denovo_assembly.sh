#!/bin/bash
# MY LAB NOTES - DE NOVO GENOME ASSEMBLY
# Workflow: Install tools -> Download Data -> QC -> Assembly -> Analysis

# 1- Install Necessary Tools
# Installing FASTQC for quality check, Megahit for assembly, and gdown for downloading
conda install -c bioconda fastqc
conda install -c bioconda megahit
conda install -c conda-forge gdown

# 2- Setup Workspace
# Creating a specific directory for Lab 07 to keep things organized
cd ~
mkdir Lab07
cd Lab07

# 3- Download Sequencing Data
# Downloading paired-end reads (Read 1 and Read 2) using gdown
gdown https://drive.google.com/uc?id=1CiRkrUcP3S_oNiluGQ1Mh1qSU-3FpKdF # Read 1
gdown https://drive.google.com/uc?id=14di4CJ_J8TrRwISRQm0Nbt9_tILcYF9N # Read 2

# 4- Visualizing Raw Data
# Viewing the first few lines of the compressed FASTQ file without unzipping it completely
gunzip -c read_1.fq.gz | less

# 5- Quality Control (QC)
# Running FASTQC on all .gz files to check for sequencing errors or adapters
fastqc *.gz
# (After this step, I need to open the generated HTML files in a web browser)

# 6- De Novo Assembly
# Running Megahit with paired-end reads (-1 and -2) and specifying output folder (-o)
megahit -1 read_1.fq.gz -2 read_2.fq.gz -o Unknown_genome_megahit

# 7- Inspecting the Assembly
# Navigating to the results folder and viewing the assembled contigs
cd Unknown_genome_megahit/
ls -al
less final.contigs.fa
