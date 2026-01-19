# Title: Biostatistics and Data Visualization Portfolio
# Description: Demonstrating data manipulation (tidyverse), statistical testing (t-tests), 
# and advanced visualization (ggplot2) using biological datasets.

# Setup and Environment
# Loading core libraries for data science
if (!require("tidyverse")) install.packages("tidyverse")
library(tidyverse)
library(ggplot2)

# Data Manipulation with Tidyverse
# Using the ToothGrowth dataset to demonstrate pipe (%>%) operations
data(ToothGrowth)
tg <- ToothGrowth

# Summarizing biological data: Mean and SD for different doses/supplements
tg_summary <- tg %>% 
  group_by(supp, dose) %>% 
  summarise(
    mean_len = mean(len), 
    sd_len = sd(len), 
    sample_count = n()
  )
print(tg_summary)


# Statistical Hypothesis Testing
# Performing t-tests to compare lengths between different supplement groups (OJ vs VC)
oj_len <- tg %>% filter(supp == "OJ") %>% pull(len)
vc_len <- tg %>% filter(supp == "VC") %>% pull(len)

# Testing the hypothesis that OJ supplement results in greater growth
t_test_result <- t.test(oj_len, vc_len, alternative = "greater", conf.level = 0.95)
print(t_test_result) # P-value indicates statistical significance

# Advanced Visualization with ggplot2
# Visualizing Iris dataset: Relationship between Species and Sepal Length
ggplot(data = iris, aes(x = Species, y = Sepal.Length, fill = Species)) +
  geom_boxplot() +
  stat_summary(fun = mean, geom = "point", shape = 5, size = 4) +
  labs(title = "Iris Boxplot: Sepal Length by Species", y = "Sepal Length (cm)") +
  theme_minimal()

# Visualizing distributions: Histogram of Sepal Width across species
ggplot(data = iris, aes(x = Sepal.Width, fill = Species)) +
  geom_histogram(binwidth = 0.2, color = "black", alpha = 0.7) +
  facet_grid(cols = vars(Species)) +
  labs(title = "Distribution of Sepal Width", x = "Sepal Width", y = "Frequency") +
  theme_light()

# Foundations of Data Structures
# Demonstrating vectorization and matrix logic (crucial for count matrices)
A <- matrix(c(2, 4, 3, 1, 5, 7), nrow = 2, ncol = 3, byrow = TRUE)
print("Matrix A (2x3):")
print(A)

# Row and column access
print(paste("Accessing row 2:", paste(A[2, ], collapse = ", ")))
