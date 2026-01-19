# Foundations of R Programming for Biological Data
# Basic R operations, vector logic, and matrix manipulation.

# 1- Basic Operations and Environment Setup 
# Loading tidyverse for future data manipulation
if (!require("tidyverse")) install.packages("tidyverse")
library(tidyverse)

# Variable assignment and logical checks
a <- 2
b <- 9.5
z <- a > b  # Returns FALSE
class(a)    # Numeric
class(z)    # Logical

# 2-Vectors and Indexing
# Vectors are fundamental for handling sequence or expression data
my_vec1 <- c("aa", "bb", "cc", "dd", "ee")
my_vec2 <- c(1, 2, 3, 4, 5)

# Vectorized arithmetic (very efficient in R)
scaled_vec <- 3 * (my_vec2 + 10) / 5

# Indexing techniques: Position-based and Logical
# Analysing if we can see data precisely
my_vec1[3]           # Access 3rd element
my_vec1[3:5]         # Range access
my_vec1[-4]          # Exclude 4th element

# Logical indexing (Crucial for filtering biological datasets)
ls_filter <- c(FALSE, TRUE, FALSE, TRUE, FALSE)
filtered_s <- my_vec1[ls_filter]

# 3- Matrices
# Understanding how to structure and access 2D biological data
A <- matrix(
  c(2, 4, 3, 1, 5, 7), 
  nrow = 2, 
  ncol = 3, 
  byrow = TRUE
)

# Accessing elements: matrix[row, column]
val_2_3 <- A[2, 3]  # Specific element
row_2   <- A[2, ]   # Entire second row
col_3   <- A[, 3]   # Entire third column

# Matrix properties and transformations
transposed_A <- t(A)
dimensions   <- dim(A) # [Rows, Columns]

# Combining data structures
B <- matrix(c(2, 4, 3, 1, 5, 7), nrow = 3, ncol = 2)
combined_cols <- cbind(A, t(B))

# 4- Data Frames and Metadata Exploration
# Using the built-in mtcars dataset as a practice environment
df <- data.frame(
  id = c(1, 2, 3), 
  gene = c("geneA", "geneB", "geneC"), 
  active = c(TRUE, FALSE, TRUE)
)

# Exploring mtcars
# dim(mtcars) shows dimensions; head(mtcars) shows first rows
print(summary(mtcars$hp))

# Corrected statistical calculations
# Fixed error where the dataframe name was mismatched
average_hp <- mean(mtcars$hp, na.rm = TRUE)
efficient_cars <- mtcars[which(mtcars$mpg > 20), ]

print(paste("Average Horsepower:", round(average_hp, 2)))
