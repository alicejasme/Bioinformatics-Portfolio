import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from matplotlib_venn import venn3

# --- Population-Based Variant Frequency Analysis ---
# Description: This script processes genomic variant data, handles missing values 
# using population-specific means, and visualizes overlaps across populations.

file_path = 'variants.tsv'
try:
    df = pd.read_csv(file_path, sep='\t')
except FileNotFoundError:
    print(f"Error: '{file_path}' not found. Please check the file path.")
    exit()

# --- Task 1: Handling Missing Values in Frequency ---
# Converting 'Frequency' to numeric and filling NaNs with population-specific means.
df['Frequency'] = pd.to_numeric(df['Frequency'], errors='coerce')
df['Frequency'] = df['Frequency'].fillna(df.groupby('Population')['Frequency'].transform('mean'))

# --- Task 2: Handling Clinical Significance ---
# Imputing missing 'Clinical_Significance' values using the mode (most frequent value) of each population.
df['Clinical_Significance'].replace(['NaN', ''], np.nan, inplace=True)

def get_population_mode(series):
    modes = series.mode()
    return modes[0] if not modes.empty else np.nan

df['Clinical_Significance'] = df.groupby('Population')['Clinical_Significance'].transform(
    lambda x: x.fillna(get_population_mode(x))
)

# --- Task 3: Filtering Pathogenic Variants ---
# Filtering variants that are both 'Pathogenic' and have a frequency >= population mean.
pop_means = df.groupby('Population')['Frequency'].mean()
df['Pop_Mean_Ref'] = df['Population'].map(pop_means)

pathogenic_df = df[
    (df['Clinical_Significance'] == 'Pathogenic') & 
    (df['Frequency'] >= df['Pop_Mean_Ref'])
]

# --- Task 4: Intersection Visualization (Venn Diagram) ---
# Grouping unique variants by population for visualization.
populations = ['African', 'European', 'Asian']
variant_sets = [set(pathogenic_df[pathogenic_df['Population'] == p]['Variant']) for p in populations]

if len(variant_sets) == 3:
    plt.figure(figsize=(8, 8))
    venn3(variant_sets, set_labels=populations)
    plt.title("Overlap of Pathogenic Variants Across Populations")
    plt.savefig("venn_diagram_pathogenic.png")
    print("Analysis complete. Venn diagram saved as 'venn_diagram_pathogenic.png'.")
