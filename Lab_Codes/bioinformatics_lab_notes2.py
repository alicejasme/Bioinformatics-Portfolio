#!/usr/bin/python
import math
import random

# 1- Built-in Functions
# Functions like sum() and len() are available without loading libraries
my_list = [1,3,5,7,9,2,4,6,2,4,6,2,5,6,7,2,1]
total = sum(my_list)
print("Total:", total)

# 2- External Libraries
# Import 'math' for functions like sqrt(); 'round()' is a built-in helper
square_root_10 = math.sqrt(10)
print("Sqrt 10:", round(square_root_10, 2))

# 3- Generating Random DNA Sequences
# random.choice() picks a single element from a list
print("Random nucleotide:", random.choice(['A', 'C', 'G', 'T']))

# Loop to build a 10-mer by appending characters to a string
rand_seq = ""
for i in range(10): # Runs for 10 iterations
    rand_seq = rand_seq + random.choice(['A', 'C', 'G', 'T'])
print("Random 10-mer:", rand_seq)

# 4- Creating Custom Functions 
# Define functions with 'def' before calling them in the 'main' section
def generate_random_DNA(length):
    """Returns a random DNA sequence of a specified length"""
    new_seq = ""
    for i in range(length): # Iterates 'length' number of times
        new_seq = new_seq + random.choice(['A', 'C', 'G', 'T'])
    return new_seq # Sends the final string back to the user

# Main Code 
# Testing the function by calling it multiple times in a loop
print("\n--- Testing Custom Function ---")
for i in range(5):
    print("Random 15-mer:", generate_random_DNA(15))
