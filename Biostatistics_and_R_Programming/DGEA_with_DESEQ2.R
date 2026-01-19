# DGEA WITH DESEQ2
# Data Loading -> DESeq2 Analysis -> Visualization -> Clustering

# 1- Setup and Library Loading
# Install required packages if missing --BiocManager is the standard for BioC--
if (!requireNamespace("BiocManager", quietly = TRUE))
  install.packages("BiocManager")

if (!requireNamespace("DESeq2", quietly = TRUE))
  BiocManager::install("DESeq2")

# Load necessary libraries for analysis and visualization
library("DESeq2")
library("pasilla")
library("ggplot2")
library("EnhancedVolcano")
library("pheatmap")
library("dendextend")
library("edgeR")

# 2- Data Loading and Preprocessing
# Load the 'pasilla' dataset included in the package
pasCts <- system.file("extdata", "pasilla_gene_counts.tsv", package="pasilla", mustWork=TRUE)
pasAnno <- system.file("extdata", "pasilla_sample_annotation.csv", package="pasilla", mustWork=TRUE)

# Read count matrix and sample annotation
cts <- as.matrix(read.csv(pasCts, sep="\t", row.names="gene_id"))
coldata <- read.csv(pasAnno, row.names=1)

# Clean and organize metadata
coldata <- coldata[, c("condition", "type")]
coldata$condition <- factor(coldata$condition)
coldata$type <- factor(coldata$type)

# Fix row names to match count matrix columns
rownames(coldata) <- sub("fb", "", rownames(coldata))
cts <- cts[, rownames(coldata)] # Reorder counts to match metadata

# 3- Construct DESeqDataSet
# Create the main object for Differential Expression Analysis
dds <- DESeqDataSetFromMatrix(countData = cts,
                              colData = coldata,
                              design = ~ condition)

# Pre-filtering: Keep genes with at least 10 counts total
keep <- rowSums(counts(dds)) >= 10
dds <- dds[keep, ]

# 4- Run Differential Expression Analysis
# Define reference level and run the pipeline
dds$condition <- factor(dds$condition, levels = c("untreated", "treated"))
dds <- DESeq(dds)

# Extract results
res <- results(dds)
resOrdered <- res[order(res$pvalue), ] # Sort by significance (p-value)

# 5- Exploratory Visualization
# MA Plot: Shows log fold change vs mean expression
plotMA(res, ylim=c(-2,2))

# Plot Counts: Visualize the most significant gene
d <- plotCounts(dds, gene=which.min(res$padj), intgroup="condition", returnData=TRUE)
ggplot(d, aes(x=condition, y=count, color=condition)) + 
  geom_point(position=position_jitter(w=0.1, h=0), size=4) +
  scale_y_log10()

# 6- Advanced Visualization (Volcano Plot)
# Visualize significance vs fold change
EnhancedVolcano(res,
                lab = rownames(res),
                x = 'log2FoldChange',
                y = 'pvalue',
                labSize = 3)

# 7- Clustering Analysis
# Normalize data using CPM (Counts Per Million) for clustering
cpm_pas <- edgeR::cpm(cts)

# K-means clustering (k=2)
pas_k2 <- kmeans(t(cpm_pas), centers = 2, iter.max = 100)

# Hierarchical Clustering
d_pas <- dist(t(cpm_pas), method = 'euclidean') # Calculate distance
hc_pas <- hclust(d_pas, method = "complete")    # Cluster

# Plot Dendrogram
dend <- as.dendrogram(hc_pas)
dend <- color_branches(dend)
plot(dend, main = "Clustered Pasilla Data")

# 8- Heatmap of DEGs
# Filter for significant Differentially Expressed Genes (padj < 0.05 & FC > 1)
DEGs <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) > 1.0 ),]

# Plot heatmap showing expression patterns of significant genes
pheatmap::pheatmap(as.matrix(cpm_pas[rownames(DEGs),]), scale = "row")
