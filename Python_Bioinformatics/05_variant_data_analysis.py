#!/usr/bin/env python
# DATA SCIENCE & VISUALIZATION
# Pandas DataFrames, Missing Value Imputation, Filtering, and Venn Diagrams.
# !! Requirement: 'variants.tsv' input file.

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from matplotlib_venn import venn3

print("--- Population-Based Variant Frequency Analysis ---")

# 1. Load Data
file_path = 'variants.tsv'
try:
    df = pd.read_csv(file_path, sep='\t')
    print(f"Data loaded successfully. Rows: {len(df)}")
except FileNotFoundError:
    print(f"Warning: '{file_path}' not found. Please ensure the file exists to run this analysis.")
    # Creating a dummy dataframe just to demonstrate the logic if file is missing
    data = {
        'Population': ['African', 'European', 'Asian', 'African', 'European'],
        'Frequency': [0.1, np.nan, 0.05, 0.2, 0.01],
        'Clinical_Significance': ['Pathogenic', 'Pathogenic', '', 'Benign', 'Pathogenic'],
        'Variant': ['rs1', 'rs2', 'rs3', 'rs4', 'rs5']
    }
    df = pd.DataFrame(data)
    print("Using dummy data for demonstration...")

# 2. Handling Missing Values (Frequency)
# Strategy: Fill NaNs with the mean frequency of the specific population
print("Imputing missing frequencies...")
df['Frequency'] = pd.to_numeric(df['Frequency'], errors='coerce')
df['Frequency'] = df['Frequency'].fillna(df.groupby('Population')['Frequency'].transform('mean'))


# 3. Handling Clinical Significance
# Strategy: Fill missing values with the Mode (most common value) of the population
print("Imputing clinical significance...")
df['Clinical_Significance'] = df['Clinical_Significance'].replace(['NaN', ''], np.nan)

def get_population_mode(series):
    """Returns the mode of a series, or NaN if empty."""
    modes = series.mode()
    return modes[0] if not modes.empty else np.nan

df['Clinical_Significance'] = df.groupby('Population')['Clinical_Significance'].transform(
    lambda x: x.fillna(get_population_mode(x))
)


# 4. Filtering Pathogenic Variants
# Filter: Variants that are 'Pathogenic' AND have Frequency >= Population Mean
print("Filtering for high-frequency pathogenic variants...")
pop_means = df.groupby('Population')['Frequency'].mean()
# Map the mean back to the original dataframe for comparison
df['Pop_Mean_Ref'] = df['Population'].map(pop_means)

pathogenic_df = df[
    (df['Clinical_Significance'] == 'Pathogenic') & 
    (df['Frequency'] >= df['Pop_Mean_Ref'])
]
print(f"Found {len(pathogenic_df)} variants matching criteria.")


# 5. Visualization (Venn Diagram)
# Visualize the overlap of these variants across different populations
populations = ['African', 'European', 'Asian']

# Create sets of variants for each population found in the filtered data
variant_sets = []
for p in populations:
    variants = set(pathogenic_df[pathogenic_df['Population'] == p]['Variant'])
    variant_sets.append(variants)

# Plotting
# Note: Requires at least some data in each category to plot correctly
try:
    plt.figure(figsize=(8, 8))
    venn3(variant_sets, set_labels=populations)
    plt.title("Overlap of Pathogenic Variants Across Populations")
    
    # Save the output
    output_file = "venn_diagram_pathogenic.png"
    plt.savefig(output_file)
    print(f"Analysis complete. Plot saved as '{output_file}'.")
except Exception as e:
    print(f"Could not plot Venn diagram (Data might be insufficient in dummy mode): {e}")
