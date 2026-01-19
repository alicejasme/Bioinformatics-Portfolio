#!/usr/bin/python
# Basic Sequence Manipulation and Matrix Logic.

# 1. String Manipulation & Counting Nucleotides
sequence = 'GATTACA'
print(f"Counting Adenine: {sequence.count('A')}")
print(f"RNA Conversion (T to U): {sequence.replace('T', 'U')}")

# 2. Matrix Operations
# Matrix logic is fundamental for handling scRNA-seq count matrices.
matrix = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12], [13, 14, 15]]

# Accessing specific rows and columns
print("Row 2:", matrix[1]) 
print("Item in 2nd row, 3rd column:", matrix[1][2])

# 3. Purine & Pyrimidine Counters
# Custom functions to analyze DNA sequence composition.
def purine_counter(seq):
    num_purines = sum(1 for nuc in seq if nuc in ['A', 'G'])
    return num_purines

# Usage example
dna_seq = 'CAGTCAGTAAACCTGG'
print("Number of purines:", purine_counter(dna_seq))
