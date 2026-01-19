#!/usr/bin/python
# Basic Sequence Analysis and Matrix Operations

sequence = 'GATTACA'

# -String Operations
# Demonstrating basic loops and slicing
for s in sequence:
    print(s)

# Cumulative slicing of the sequence
for i in range(len(sequence)):
    print(sequence[0:i+1])

# Nucleotide counting using built-in string methods
print("A count:", sequence.count('A'))
print("T count:", sequence.count('T'))
print("G count:", sequence.count('G'))
print("C count:", sequence.count('C'))

# Case conversion and RNA transcription (T -> U)
print("Lower case:", sequence.lower())
print("RNA converted:", sequence.replace('T', 'U'))
print("Uracil count in RNA:", sequence.replace('T', 'U').count('U'))

# Identifying a specific motif (TAC) with sliding window logic
sequence = 'GATTACA'
for i in range(len(sequence)):
    if sequence[i:i+3] == 'TAC':
        print(sequence[i:i+3], "\t", "1" ) # Motif found
    else:
        print(sequence[i:i+3] + "\t" + "0" ) # Motif not found

# -Matrix Operations
# Matrix logic is essential for scRNA-seq count matrices
matrix = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [10, 11, 12], [13, 14, 15]]

print("First row:", matrix[0]) 
print("Second row:", matrix[1]) 
print("Total number of rows:", len(matrix))

# Printing row by row with indexing
for i in range(len(matrix)):
    # Balancing 0-index for human-readable output (Row 1, 2, etc.)
    print("Row index:", i+1, matrix[i]) 

print("Specific item (Row 2, Column 3):", matrix[1][2])

# Nested loop to iterate through every element in the matrix
for i in range(len(matrix)):
    for j in range(len(matrix[i])):
        print(f"Position [{i}][{j}] value: {matrix[i][j]}")

# -Functional Bioinformatics
# Defining custom functions for nucleotide classification
sequence_data = 'CAGTCAGTAAACCTGG'

def purine_counter(seq):
    num_purines = 0 # Initialize counter
    for i in range(len(seq)):
        nuc = seq[i]
        if nuc in ['A', 'G']:
            num_purines = num_purines + 1
    return num_purines

def pyrimidine_counter(seq):
    num_pyrimidines = 0 # Initialize counter
    for j in range(len(seq)):
        nuc = seq[j]
        if nuc in ['C', 'T']:
            num_pyrimidines = num_pyrimidines + 1
    return num_pyrimidines

print("Analysis of sequence:", sequence_data)
print("Number of purines: ", purine_counter(sequence_data))
print("Number of pyrimidines: ", pyrimidine_counter(sequence_data))
