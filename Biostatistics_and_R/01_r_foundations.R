# R BIOSTATISTICS & BASICS
# Hypothesis Testing (T-test), Tidyverse, ggplot2 Visualization, and Matrix Logic.

# - 1. Basics & Data Structures -
print("--- 1. Basic Operations ---")
# Vector recycling and math checks
pi_rep <- rep(3.14, time=3) 
print(pi_rep)

# Handling missing values (Debugging checks)
z <- c(1, 2, 3, NA)
print(paste("Is there NA?", any(is.na(z))))

# - 2. Dataset Exploration -
print("--- 2. Dataset Exploration (mtcars) ---")
data(mtcars)
# Efficient filtering: Looking for efficient (>20 mpg) and powerful (>80 hp) cars
efficient_cars <- mtcars[which(mtcars$mpg > 20 & mtcars$hp > 80), ]
print(paste("Number of efficient & powerful cars:", nrow(efficient_cars)))

# - 3. Hypothesis Testing (Biostatistics Core) -
print("--- 3. Hypothesis Testing (ToothGrowth) ---")
# Dataset: Effect of Vitamin C (VC) vs Orange Juice (OJ) on tooth growth
data(ToothGrowth)
tg <- ToothGrowth

# Subset data
oj_len <- tg[which(tg$supp == "OJ"), "len"]
vc_len <- tg[which(tg$supp == "VC"), "len"]

# T-Test Logic:
# H0 (Null Hypothesis): No difference between OJ and VC.
# H1 (Alternative): OJ results in greater growth than VC.
print("Running T-Test...")
t_result <- t.test(oj_len, vc_len, alternative = "greater", paired = FALSE, conf.level = 0.95)
print(t_result)
# Interpretation: If p-value < 0.05, we reject H0.

# - 4. Modern Tools: Tidyverse & Visualization -
# Requirement: install.packages("tidyverse")
library(tidyverse)
library(ggplot2)

print("--- 4. Data Visualization ---")

# Summary stats using pipes (%>%)
summary_stats <- tg %>% 
  group_by(supp, dose) %>% 
  summarise(lenmean=mean(len), lensd=sd(len), count= n(), .groups='drop')
print(summary_stats)

# Visualization 1: Scatter Plot
# Plotting Dose vs Length
plot1 <- ggplot(tg, aes(x = dose, y = len)) + 
  geom_point(aes(color=supp)) +
  labs(title = "Dose vs Length Comparison", subtitle = "Scatter Plot")
# ggsave("dose_scatter.png", plot1) # Optional: Save plot

# Visualization 2: Boxplot with Facets
# This shows the distribution spread clearly
tg$dose <- as.factor(tg$dose)
plot2 <- ggplot(tg, aes(x = supp, y = len)) +
  geom_boxplot(aes(fill=supp)) + 
  facet_grid(cols = vars(dose)) +
  theme_minimal() +
  labs(title = "Effect of Supplement Type by Dose", subtitle = "Boxplot Analysis")
# ggsave("dose_boxplot.png", plot2)

print("Plots generated. (Check output/plots pane)")

# - 5. Matrix Logic -
# Essential for handling RNA-Seq Count Matrices
A <- matrix(c(2, 4, 3, 1, 5, 7), nrow = 2, ncol = 3, byrow = TRUE)
print(paste("Matrix Element [2,3]:", A[2, 3]))
