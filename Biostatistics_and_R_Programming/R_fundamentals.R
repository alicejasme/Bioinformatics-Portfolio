# R Foundations and Biostatistics
# This script contains my initial R exercises and statistical analysis projects.
# It covers basic data types, matrix logic, and hypothesis testing.

# 1- Basics & Data Structures
# Testing simple operations and vector recycling
1 + 2
x <- 1
my_vec <- c(1, 2, 3)
pi_rep <- rep(3.14, time=30) # Pi constant repetition test

# Character vectors and pasting strings
fname <- "Yasemin"; lname <- "Safa"
paste(fname, lname)

# Handling missing values and special cases (debugging checks)
z <- c(1, 2, 3, NA)
is.na(z)
0/0      # NaN check
Inf - Inf # Undefined check

# 2- Dataset Exploration (mtcars & ToothGrowth)
# Exploring built-in datasets using base R methods
data(mtcars)
class(mtcars)
dim(mtcars) # Checking rows and columns

# Filtering using which() - My preferred method for subsetting
# Looking for cars with more than 20 mpg
efficient_cars <- mtcars[which(mtcars$mpg > 20) , ]
high_power <- mtcars[which(mtcars$hp > 80) , ] #

# Statistical summary of ToothGrowth dataset
tg <- ToothGrowth
summary(tg)
mean_dose <- mean(tg$dose)
sd_len <- sd(tg$len) # Standard deviation

# 3- Hypothesis Testing (T-Tests)
# Comparing Vitamin C (VC) vs Orange Juice (OJ) effects on growth
oj_len <- tg[which(tg$supp == "OJ"), "len"]
vc_len <- tg[which(tg$supp == "VC"), "len"]

# H0: No difference between supplements
# Alternative: OJ results in greater growth
t.test(oj_len, vc_len, alternative = "greater", paired = FALSE, conf.level = 0.95)
# Result: If p < 0.05, we reject the null hypothesis.

# 4- Modern Tools: Tidyverse & Visualization
# Learning to use pipes (%>%) for cleaner code workflows
library(tidyverse)

tg %>% 
  group_by(supp, dose) %>% 
  summarise(lenmean=mean(len), lensd=sd(len), count= n())

# Visualizing with ggplot2
# Scatter plot to see the distribution of dose vs length
ggplot(tg, aes(x = dose, y = len)) + 
  geom_point(aes(color=supp)) +
  labs(title = "Dose vs Length Comparison")

# Boxplot with facets to see the impact of supplement type
tg$dose <- as.factor(tg$dose)
ggplot(tg, aes(x = supp, y = len)) +
  geom_boxplot(aes(fill=supp)) + 
  facet_grid(cols = vars(dose)) +
  theme_minimal()

# 5- Matrix Logic (Essential for Count Matrices)
# Creating a 2x3 matrix to practice row/column indexing
A <- matrix(
  c(2, 4, 3, 1, 5, 7), 
  nrow = 2, 
  ncol = 3, 
  byrow = TRUE
)

# Row and column access tests
A[2, 3] # Specific element
A[2, ]  # Entire 2. row
