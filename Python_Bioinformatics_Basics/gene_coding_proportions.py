#!/usr/bin/python

num_genes = 30000 #protein coding genes
avg_length = 3000.0 #avg base pairs
total_genome = 3E9 #total base pairs

#Approximate total gene coding length
total_gene_length = num_genes * avg_length

#Proportion of coding genes in genome
proportion_gene = total_gene_length / total_genome

#Print answers
print(total_gene_length, proportion_gene)

sequence = 'ASDFGHJKLQWERTY'
for e in sequence:
    print(e)

'''mylist = [1, 3, "ATGC", 22, "one million", "4.2"]
for item in mylist[:-1]:
    print(item)'''

item1 = "ANANAS"
item2 = "SANANE"
if item1 == item2:
    print("they are same")
else: 
    print("they are different")

check_aa = sequence[0]
if check_aa == 'R':
    print("This is arginine")
else:
    print("This is not arginine!!!")

#Looping and conditionals
for aa in sequence:
    if aa == 'R':
        print(aa, 'is R')
    else:
        print(aa, 'is not R')
        if aa in ['K', 'Y']:
            print(aa, 'is K or Y')
