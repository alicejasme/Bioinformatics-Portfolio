# ADVANCED VISUALIZATION & CLUSTERING
# Volcano Plots, Heatmaps, Hierarchical Clustering, K-Means.

# Setup (Loading Libraries and Data) 
library("DESeq2")
library("pasilla")
library("ggplot2")

# Install visualization specific packages if needed
if (!requireNamespace("EnhancedVolcano", quietly = TRUE)) BiocManager::install("EnhancedVolcano")
if (!requireNamespace("pheatmap", quietly = TRUE)) install.packages("pheatmap")
if (!requireNamespace("dendextend", quietly = TRUE)) install.packages("dendextend")
library("EnhancedVolcano")
library("pheatmap")
library("dendextend")

# (Re-loading processed data for standalone execution)
pasCts <- system.file("extdata", "pasilla_gene_counts.tsv", package="pasilla", mustWork=TRUE)
pasAnno <- system.file("extdata", "pasilla_sample_annotation.csv", package="pasilla", mustWork=TRUE)
cts <- as.matrix(read.csv(pasCts, sep="\t", row.names="gene_id"))
coldata <- read.csv(pasAnno, row.names=1)
rownames(coldata) <- sub("fb", "", rownames(coldata))
cts <- cts[, rownames(coldata)]
dds <- DESeqDataSetFromMatrix(countData = cts, colData = coldata, design = ~ condition)
dds <- DESeq(dds)
res <- results(dds)

print("--- Generating Advanced Plots ---")

# Volcano Plot
# The industry standard for showing significance vs magnitude of change
EnhancedVolcano(res,
                lab = rownames(res),
                x = 'log2FoldChange',
                y = 'pvalue',
                title = 'Volcano Plot: Treated vs Untreated',
                pCutoff = 10e-10,
                FCcutoff = 1.0,
                pointSize = 3.0,
                labSize = 3.0)

# Gene Clustering (Heatmap)
print("--- Generating Heatmap of DEGs ---")

# Normalize counts using CPM (Counts Per Million) for fair comparison
cpm_pas <- edgeR::cpm(counts(dds))

# Select Top Significant Genes (Adjusted P < 0.05 & Fold Change > 2)
# We filter strictly to see clear patterns in the heatmap
sig_genes <- res[which(res$padj < 0.05 & abs(res$log2FoldChange) > 1), ]
top_genes_matrix <- cpm_pas[rownames(sig_genes), ]

# Plot Heatmap
# scale="row" standardizes expression across samples to highlight patterns
pheatmap(as.matrix(top_genes_matrix), 
         scale = "row", 
         show_rownames = FALSE, 
         main = "Heatmap of Significantly Expressed Genes")

# Dendrogram - sample clustering -
print("--- Hierarchical Clustering of Samples ---")

# Calculate euclidean distance between samples based on expression profiles
d_pas <- dist(t(cpm_pas), method = 'euclidean')

# Perform hierarchical clustering
hc_pas <- hclust(d_pas, method = "complete")

# Visualizing the dendrogram
dend <- as.dendrogram(hc_pas)
dend <- color_branches(dend, k=2) # Color into 2 main groups
plot(dend, main = "Clustered Samples (Dendrogram)", ylab = "Euclidean Distance")

# K-Means Clustering
# Unsupervised learning to find 2 distinct groups in the data
pas_k2 <- kmeans(t(cpm_pas), centers = 2, iter.max = 100)
print("K-Means Cluster Sizes:")
print(pas_k2$size)
