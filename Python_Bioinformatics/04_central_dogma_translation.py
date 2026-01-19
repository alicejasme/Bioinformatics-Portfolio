#!/usr/bin/env python
#  CENTRAL DOGMA - rosalind problem
# Logic: Translating RNA sequences into Proteins using a Codon Table.

def translate_rna_to_protein(rna_seq):
    """
    Translates an RNA sequence into a protein string based on the standard genetic code.
    Translation stops when a STOP codon is encountered.
    """
    
    # Standard Genetic Code Dictionary
    codon_table = {
        'UUU': 'F', 'CUU': 'L', 'AUU': 'I', 'GUU': 'V',
        'UUC': 'F', 'CUC': 'L', 'AUC': 'I', 'GUC': 'V',
        'UUA': 'L', 'CUA': 'L', 'AUA': 'I', 'GUA': 'V',
        'UUG': 'L', 'CUG': 'L', 'AUG': 'M', 'GUG': 'V',
        'UCU': 'S', 'CCU': 'P', 'ACU': 'T', 'GCU': 'A',
        'UCC': 'S', 'CCC': 'P', 'ACC': 'T', 'GCC': 'A',
        'UCA': 'S', 'CCA': 'P', 'ACA': 'T', 'GCA': 'A',
        'UCG': 'S', 'CCG': 'P', 'ACG': 'T', 'GCG': 'A',
        'UAU': 'Y', 'CAU': 'H', 'AAU': 'N', 'GAU': 'D',
        'UAC': 'Y', 'CAC': 'H', 'AAC': 'N', 'GAC': 'D',
        'UAA': 'Stop', 'CAA': 'Q', 'AAA': 'K', 'GAA': 'E',
        'UAG': 'Stop', 'CAG': 'Q', 'AAG': 'K', 'GAG': 'E',
        'UGU': 'C', 'CGU': 'R', 'AGU': 'S', 'GGU': 'G',
        'UGC': 'C', 'CGC': 'R', 'AGC': 'S', 'GGC': 'G',
        'UGA': 'Stop', 'CGA': 'R', 'AGA': 'R', 'GGA': 'G',
        'UGG': 'W', 'CGG': 'R', 'AGG': 'R', 'GGG': 'G'
    }

    protein = ""
    
    # Analyze sequence in steps of 3 (Codons)
    if len(rna_seq) % 3 == 0:
        for i in range(0, len(rna_seq), 3):
            codon = rna_seq[i:i+3]
            amino_acid = codon_table.get(codon, '?') # Returns '?' if codon is invalid
            
            if amino_acid == 'Stop':
                print(f"Stop codon found at position {i}. Translation ending.")
                break
            
            protein += amino_acid
    else:
        return "Error: Sequence length is not a multiple of 3."

    return protein

# --- Main Execution ---
if __name__ == "__main__":
    # Test Data
    input_rna = "AUGGCCAUGGCGCCCAGAACUGAGAUCAAUAGUACCCGUAUUAACGGGUGA"
    
    print(f"Input RNA: {input_rna}")
    
    # Perform Translation
    protein_seq = translate_rna_to_protein(input_rna)
    
    print(f"Protein:   {protein_seq}")
