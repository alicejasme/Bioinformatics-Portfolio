# R FOUNDATIONS
# Variables, Vectors, Matrices, Data Frames, and Normalization Logic.

# - 1. Installation & Setup (Reference) -
# Commands to install R environment on Linux (Terminal commands, not R code)
# sudo apt -y install r-base gdebi-core
# wget https://download1.rstudio.org/desktop/bionic/amd64/rstudio-2021.09.1-372-amd64.deb
# sudo gdebi rstudio-1.2.5019-amd64.deb

# - 2. Basic Operations -
print("--- Basic Math & Logic ---")
x <- 1           # Assignment
print(x + 2)     # Arithmetic

# Logical checks
a <- 2; b <- 9.5
is_greater <- a > b
print(paste("Is 2 > 9.5?", is_greater)) # Paste concatenates strings

# - 3. Vectors -
print("--- Vector Operations ---")
my_vec <- c(1, 2, 3, 4, 5)
scaled_vec <- 2 * my_vec       # Vectorized multiplication
print(scaled_vec)

# Indexing (R starts at 1)
s <- c("aa", "bb", "cc", "dd", "ee")
print(paste("3rd Element:", s[3]))
print(paste("Subset (2,3):", paste(s[c(2, 3)], collapse=" ")))

# - 4. Matrices -
print("--- Matrix Manipulations ---")
# Create 2x3 matrix
A <- matrix(c(2, 4, 3, 1, 5, 7), nrow=2, ncol=3, byrow=TRUE)
print(A)

# Transpose
B <- matrix(c(2, 4, 3, 1, 5, 7), nrow=3, ncol=2)
combined <- cbind(A, t(B)) # Combine columns with transposed B
print("Combined Matrix:")
print(combined)

# - 5. Data Frames (mtcars Dataset) -
print("--- Data Frame Analysis ---")
data(mtcars)
mean_hp <- mean(mtcars$hp)
print(paste("Average Horsepower:", round(mean_hp, 2)))

# Subset data for a specific car
print(mtcars["Merc 280", ])

# - 6. Bioinformatics Application: CPM Normalization -
print("--- RNA-Seq CPM Calculation Logic ---")
# Simulating a Counts Matrix for demonstration
# In a real scenario: counts <- read.table("counts.txt")
counts <- data.frame(Gene = c("GeneA", "GeneB"), Counts = c(150, 850))

# 1. Calculate total library size
total_reads <- sum(counts$Counts)

# 2. Apply CPM Formula: (Count / Total) * 1 Million
counts$CPM <- counts$Counts / (total_reads / 1000000)

print(counts)
