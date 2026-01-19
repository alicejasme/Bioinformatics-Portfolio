# INTRO TO R
# Variables, Vectors, Matrices, Data Frames

# 1. Installation (Linux Terminal Commands)
# To install R and RStudio on Ubuntu (Run these in terminal, not R console):
# sudo apt -y install r-base gdebi-core
# wget https://download1.rstudio.org/desktop/bionic/amd64/rstudio-2021.09.1-372-amd64.deb
# sudo gdebi rstudio-1.2.5019-amd64.deb

# 2. Basic Operations
1 + 2          # Simple arithmetic
x <- 1         # Variable assignment (<- is standard in R !!!)
print(x)       # Printing the variable

# Logical Operations
a <- 2; b <- 9.5
z <- a > b     # Checks if 2 is greater than 9.5 (FALSE)
print(!z)      # Reverses the logic (TRUE)
class(z)       # Check data type (logical)

# Character Manipulation
fname = "John"; lname ="Doe"
paste(fname, lname) # Concatenates strings

# 3. Vectors
# Creating vectors using c() (combine) function
my_vec1 <- c("aa", "bb", "cc", "dd", "ee")
my_vec2 <- c(1, 2, 3, 4, 5)

# Vector Arithmetic
scaled_vec <- 2 * my_vec2       # Multiplies every element by 2
math_vec <- 3 * (my_vec2 + 10) / 5

# Vector Indexing (IMPORTANT: R starts at 1, unlike Python which starts at 0)
s <- c("aa", "bb", "cc", "dd", "ee")
print(s[3])        # Access 3rd element ("cc")
print(s[-4])       # Exclude the 4th element
print(s[c(2, 3)])  # Access specific indices

# 4. Matrices
# Creating a 2x3 matrix filled by rows
A <- matrix(c(2, 4, 3, 1, 5, 7), nrow=2, ncol=3, byrow=TRUE)

# Matrix Access [row, column]
print(A[2, 3])      # 2nd row, 3rd column
print(A[, 3])       # Entire 3rd column

# Transpose and Combine
B <- matrix(c(2, 4, 3, 1, 5, 7), nrow=3, ncol=2)
t(B)                # Transpose B to match A's dimensions
combined <- cbind(A, t(B)) # Combine columns

# 5. Data Frames (mtcars Dataset)
# Working with built-in datasets
data(mtcars)
head(mtcars)        # View first few rows

# Accessing Data Frame columns
mean_hp <- mean(mtcars$hp) # Calculate average Horsepower
print(mean_hp)

# Subsetting Data Frames
# Select rows where 'Merc 280' is the car name
merc_data <- mtcars["Merc 280", ]

# 6. Bioinformatics: Counts to CPM
# Simulating a workflow to normalize RNA-Seq counts (Counts Per Million)

# Loading data (Assuming file exists in working directory)
# counts <- read.table("SRR1039512.counts", sep="\t", row.names=1)

# Example logic for CPM calculation:
# 1. Sum total reads in the library
# total_reads <- sum(counts$V2)

# 2. Calculate CPM formula: (Count / Total) * 1 Million
# cpm <- counts / (total_reads / 1000000)
