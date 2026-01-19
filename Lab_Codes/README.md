# Genomics Workflows & Bash Scripting

This repository contains a collection of Bash scripts developed during the **Bioinformatics for Bioengineering** laboratories. These scripts demonstrate a progression from basic Unix operations to complex genomic pipelines, including RNA-Seq analysis, De Novo Assembly, and Variant Calling.

## 📂 File Descriptions

### **01_unix_foundations.sh**
* **Core Skills:** Directory navigation, file manipulation, and stream editing (`sed`, `awk`, `grep`).
* **Purpose:** A reference script for essential command-line operations used in bioinformatics data handling.

### **02_local_blast_workflow.sh**
* **Tools:** `BLAST+`, `makeblastdb`
* **Workflow:** Creating local protein databases, automating BLAST searches, and filtering results using E-values. Includes error handling for database indexing.

### **03_denovo_assembly.sh**
* **Tools:** `FastQC`, `fastp`, `MegaHit`, `QUAST`
* **Workflow:** A complete pipeline for assembling a genome from scratch (de novo). Covers quality control, trimming of paired-end reads, assembly, and quality assessment of contigs.

### **04_variant_calling.sh**
* **Tools:** `Samtools`, `Bcftools`, `Bowtie2`
* **Workflow:** Processing aligned BAM files to identify SNPs and Indels (Variant Calling). Includes steps for generating genotype likelihoods (mpileup) and filtering variants based on quality scores.

### **05_rnaseq_pipeline.sh**
* **Tools:** `STAR`, `HTSeq`, `Samtools`
* **Workflow:** An RNA-Seq analysis pipeline. Performs genome indexing, read alignment using the STAR aligner, and gene quantification (counting) for differential expression analysis.

### **06_demo_full_pipeline.sh**
* **Type:** Automated Demo Pipeline
* **Description:** An integrated script that connects multiple tools into a single execution flow. It automatically performs QC, alignment, sorting, indexing, and variant calling in one go.

---
**Environment:** All scripts are designed to run in a Linux environment with Conda package management.
