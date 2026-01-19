# RNA-SEQ PIPELINE (DESeq2)
# Topics: Bioconductor, Normalization, Differential Expression Analysis (DGEA).

# 1- Setting up and library loading 
# Checking and installing Bioconductor manager if missing
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

# Install DESeq2 and pasilla data package
if (!requireNamespace("DESeq2", quietly = TRUE))
  BiocManager::install(c("DESeq2", "pasilla"))

library("DESeq2")
library("pasilla")
library("ggplot2")

print("--- Data Loading & Preprocessing ---")

# 2- Data Loading (Pasilla Dataset)
# Loading the example dataset included in the package
pasCts <- system.file("extdata", "pasilla_gene_counts.tsv", package="pasilla", mustWork=TRUE)
pasAnno <- system.file("extdata", "pasilla_sample_annotation.csv", package="pasilla", mustWork=TRUE)

# Reading count matrix and metadata
cts <- as.matrix(read.csv(pasCts, sep="\t", row.names="gene_id"))
coldata <- read.csv(pasAnno, row.names=1)

# Metadata cleanup: Selecting relevant columns and converting to factors
coldata <- coldata[, c("condition", "type")]
coldata$condition <- factor(coldata$condition)
coldata$type <- factor(coldata$type)

# Fixing row names to ensure they match the count matrix
rownames(coldata) <- sub("fb", "", rownames(coldata))
cts <- cts[, rownames(coldata)] # Reordering columns

# 3- Constructing DESeqDataSet
print("--- Constructing DESeq Object ---")
dds <- DESeqDataSetFromMatrix(countData = cts,
                              colData = coldata,
                              design = ~ condition)

# Pre-filtering: Removing genes with low counts (less than 10 total)
# This reduces memory usage and increases processing speed
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep, ]

# 4- Differential Expression Analysis
print("--- Running DESeq Algorithm ---")
# Setting reference level for comparison (Untreated vs Treated)
dds$condition <- factor(dds$condition, levels = c("untreated", "treated"))

# The main function: Performs normalization, dispersion estimation, and testing
dds <- DESeq(dds)

# Extracting Results
res <- results(dds)
# Sorting by statistical significance (adjusted p-value)
resOrdered <- res[order(res$pvalue), ]

# Quick summary of results
summary(res)

# 5- Basic Quality Check (MA Plot)
# Visualizing the log2 fold changes attributable to a given variable over the mean of normalized counts
plotMA(res, ylim=c(-2,2), main="MA Plot: Log Fold Change vs Mean Expression")
