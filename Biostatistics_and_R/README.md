# Biostatistics & R Projects

In this folder, you can find my R scripts. I started with the basics of statistics and moved to advanced RNA-Seq analysis.

## 📂 File Explanations

### **01_r_biostats_basics.R**
* **Topic:** Basics & Statistics.
* **What I did:** I practiced R basics like vectors and matrices. I also performed **T-Tests** to compare different groups statistically.

### **02_r_graphics_and_visualization.R**
* **Topic:** Data Visualization.
* **What I did:** I used the **ggplot2** library to create professional graphs. I also cleaned and organized data using **Tidyverse**.
* **Plots:** Boxplots and Histograms.

### **03_rnaseq_deseq2_pipeline.R**
* **Topic:** RNA-Seq Analysis Pipeline.
* **What I did:** This is my workflow for RNA-Seq data. I used the **DESeq2** package to find differentially expressed genes (DEGs) between treated and untreated samples.

### **04_rnaseq_visualization.R**
* **Topic:** Advanced Results.
* **What I did:** I visualized the results from the analysis.
    * **Volcano Plot:** To see significant gene changes.
    * **Heatmap:** To cluster genes based on expression levels.

---

## 🛠️ Libraries Used
To run these codes, I used these packages:

```r
# Main packages
install.packages("tidyverse")
install.packages("ggplot2")

# Bioinformatics packages
BiocManager::install("DESeq2")
BiocManager::install("EnhancedVolcano")
