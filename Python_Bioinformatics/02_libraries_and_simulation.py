#!/usr/bin/env python
# LIBRARIES & SIMULATION
# Importing libraries (Math, Random), Built-in functions, and Random Sequence Generation.

import math
import random

print("....1. Built-in Functions.....")
# Functions like sum(), len(), round() are available by default
my_list = [1, 3, 5, 7, 9, 2, 4, 6, 2, 4, 6, 2, 5, 6, 7, 2, 1]
total = sum(my_list)
print(f"List: {my_list}")
print(f"Total Sum: {total}")
print(f"Length: {len(my_list)}")


print("\n--- 2. External Libraries (Math) ---")
# Importing 'math' allows access to advanced mathematical functions
number = 10
square_root = math.sqrt(number)
# Rounding the result to 2 decimal places
print(f"Square root of {number}: {round(square_root, 2)}")


print("\n--- 3. Generating Random DNA (Simulation) ---")
nucleotides = ['A', 'C', 'G', 'T']

# random.choice() picks a single element from a list
print(f"Random Single Nucleotide: {random.choice(nucleotides)}")

# Loop to build a 10-mer by appending characters
rand_seq = ""
for i in range(10): 
    rand_seq += random.choice(nucleotides)
print(f"Random 10-mer Sequence: {rand_seq}")


print("\n--- 4. Custom Function: Random DNA Generator ---")
def generate_random_DNA(length):
    """
    Generates a random DNA sequence of a specified length.
    Args: length (int)
    Returns: string (DNA sequence)
    """
    new_seq = ""
    # Using underscore (_) is common in Python when the loop variable isn't used inside
    for _ in range(length):
        new_seq += random.choice(['A', 'C', 'G', 'T'])
    return new_seq

# Testing the function
print("Generating 5 random sequences (15-bp long):")
for i in range(1, 6):
    simulated_dna = generate_random_DNA(15)
    print(f"Seq #{i}: {simulated_dna}")
