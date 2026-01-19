#!/usr/bin/python
print("This is my first script!") 

# 1- Basic Calculations
num_genes = 30000 # protein coding genes 
avg_length = 3000.0 # avg base pairs 
total_genome = 3E9 # total base pairs 

# Calculate approximate total gene coding length and proportion
total_gene_length = num_genes * avg_length 
proportion_gene = total_gene_length / total_genome 
print(total_gene_length, proportion_gene) 

# 2- Strings and Indexing
sequence = 'ASDFQWERTY' 
# Print each amino acid in the sequence 
for aa in sequence:
    print(aa) 
# Slicing examples 
print(sequence[0:3]) # First three elements 
print(sequence[:3])  

# 3- Lists and Conditionals
mylist = [1, 3, "ATGC", 22, "one million", "4.2"] 
# Loop through all but the last 2 items 
for item in mylist[:-2]:
    print(item)
# Conditional check for Arginine (R) 
check_aa = sequence[0] 
if check_aa == 'R':
    print('It is arginine') 
else:
    print('It is NOT arginine!') 

# Loop with nested conditional check 
for aa in sequence:
    if aa == 'R':
        print(aa, 'is R') 
    else:
        print(aa, 'is not R') 
        if aa in ['K', 'Y']:
            print(aa, 'is K or Y') 

# 4- String Manipulation and Counting
sequence = 'GATTACA' 
# Incremental slicing using range and len 
for i in range(len(sequence)):
    print(sequence[0:i+1]) 

# Counting nucleotides and string manipulation 
print(sequence.count('A')) 
print(sequence.lower()) 
print(sequence.replace('T', 'U').count('U')) # RNA conversion check 
# Sliding window for motif 'TAC' 
for i in range(len(sequence)):
    if sequence[i:i+3] == 'TAC':
        print(sequence[i:i+3], "\t", "1") 
    else:
        print(sequence[i:i+3] + "\t" + "0") 

# 5- Matrices
# A 2D list representing a matrix 
matrix = [[1,2,3], [4,5,6], [7,8,9], [10,11,12], [13,14,15]]

print("num rows:", len(matrix)) 
print("Item in 2nd row, 3rd col is", matrix[1][2]) # Specific access 

# Looping through rows and columns 
for i in range(len(matrix)):
    for j in range(len(matrix[i])):
        print(i, j, matrix[i][j]) 

# 6- Functions
# Function to count purines (A and G) in a sequence 
def purine_counter(seq):
    num_purines = 0 
    for i in range(len(seq)):
        nuc = seq[i] 
        if nuc in ['A', 'G']: 
            num_purines = num_purines + 1 
    return num_purines 

print("num purines :", purine_counter('CAGTCAGTAAACCTGG'))

def pyrimidine_counter(seq):
    """Counts number of Pyrimidines (C and T) in a sequence."""
    num_pyrimidines = 0
    for nuc in seq:
        if nuc in ['C', 'T']:
            num_pyrimidines += 1
    return num_pyrimidines

# Test both functions
test_seq = 'CAGTCAGTAAACCTGG'
print(f"Sequence: {test_seq}")
print(f"Purine Count: {purine_counter(test_seq)}")
print(f"Pyrimidine Count: {pyrimidine_counter(test_seq)}")

