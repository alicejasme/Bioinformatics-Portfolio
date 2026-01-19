#!/usr/bin/python
# MY BIOINFORMATICS BOOTCAMP CODES - 
# A comprehensive library for DNA sequence manipulation and analysis.
# Combines basic processing with statistical functions.

# -Sequence Manipulation Functions -

def reverse_sequence(seq):
    """Reverses the given DNA sequence."""
    return seq[::-1]

def transcribe_dna(seq):
    """Converts DNA to RNA by replacing T with U."""
    return seq.replace("T", "U")

def tandem_repeat(seq, repeats=5):
    """Repeats the sequence N times."""
    return seq * repeats

def add_polyA_tail(seq, length=10):
    """Adds Poly-A tails to both ends of the sequence."""
    tail = "A" * length
    return tail + seq + tail

def split_into_codons(seq):
    """Splits the sequence into triplets (codons)."""
    codons = []
    for i in range(0, len(seq), 3):
        codons.append(seq[i:i+3])
    return codons

# - Statistical Analysis Functions -

def sequence_to_list(seq):
    """Converts the sequence string into a list of characters."""
    return list(seq)

def count_nucleotides(seq):
    """Counts the occurrence of each nucleotide (A, T, G, C)."""
    # Initialize dictionary with zeros to ensure all bases are present
    counts = {'A': 0, 'T': 0, 'G': 0, 'C': 0}
    for nuc in seq:
        if nuc in counts:
            counts[nuc] += 1
    return counts

def map_nucleotide_positions(seq):
    """Creates a map of indices for each nucleotide."""
    # Stores a list of positions for each base
    positions = {'A': [], 'T': [], 'G': [], 'C': []}
    for index, nuc in enumerate(seq):
        if nuc in positions:
            positions[nuc].append(index)
    return positions

def analyze_sequence_pipeline(seq):
    """
    Master function that runs the full analysis pipeline.
    Returns a tuple containing: (counts, char_list, frequency_dict, positions)
    """
    counts = count_nucleotides(seq)
    char_list = sequence_to_list(seq)
    # Frequency dict (similar to counts but derived dynamically)
    freq_dict = {nuc: seq.count(nuc) for nuc in set(seq)}
    positions = map_nucleotide_positions(seq)
    
    return counts, char_list, freq_dict, positions

# - Main Execution Block -
if __name__ == "__main__":
    # Test Data
    dna_seq = "AGCTATAGT"
    print(f"Analyzing Sequence: {dna_seq}\n")

    # 1. Basic Manipulations
    print("--- Basic Manipulations ---")
    print("Reversed:", reverse_sequence(dna_seq))
    print("RNA Transcript:", transcribe_dna(dna_seq))
    print("Codons:", split_into_codons(dna_seq))
    
    # 2. Advanced Analysis Pipeline
    print("\n--- Advanced Analysis Pipeline ---")
    # Unpacking the tuple returned by the pipeline function
    nuc_counts, seq_list, nuc_freq, nuc_pos = analyze_sequence_pipeline(dna_seq)
    
    print("1. Nucleotide Counts:", nuc_counts)
    print("2. Sequence as List:", seq_list)
    print("3. Frequency Dictionary:", nuc_freq)
    print("4. Nucleotide Positions:", nuc_pos)
    
    # Example access specific data
    print("\n[Specific Check] Positions of Adenine (A):", nuc_pos['A'])
