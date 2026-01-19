# R DATA VISUALIZATION
# Advanced Plotting (ggplot2), Data Wrangling (tidyverse/dplyr), and Faceting.

# - 1. Setting Up The Environment -
if (!require("tidyverse")) install.packages("tidyverse")
library(tidyverse)
library(ggplot2)

print("--- Data Wrangling with Tidyverse ---")

# - 2. The 'Pipe' Workflow
# Using the ToothGrowth dataset to demonstrate summarizing complex data
data(ToothGrowth)
tg <- ToothGrowth

# Grouping by Supplement and Dose to get Mean and SD automatically
# "Split-Apply-Combine" logic
tg_summary <- tg %>% 
  group_by(supp, dose) %>% 
  summarise(
    mean_len = mean(len), 
    sd_len = sd(len), 
    sample_count = n(),
    .groups = 'drop'
  )

print("Summary Table Generated:")
print(tg_summary)

# - 3. Advanced Visualization (Iris Dataset) -
print("--- Generating Advanced Plots ---")
data(iris)

# Visualization A: Boxplot with Statistical Summary
# Shows the spread of data and highlights the mean
plot_box <- ggplot(data = iris, aes(x = Species, y = Sepal.Length, fill = Species)) +
  geom_boxplot(alpha = 0.7) +
  stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "white") +
  labs(
    title = "Iris Sepal Length Analysis", 
    subtitle = "Boxplot with Mean indicators (White Diamonds)",
    y = "Sepal Length (cm)"
  ) +
  theme_minimal()

# Visualization B: Histogram with Facets
# Essential for checking if data follows a Normal Distribution
plot_hist <- ggplot(data = iris, aes(x = Sepal.Width, fill = Species)) +
  geom_histogram(binwidth = 0.2, color = "black", alpha = 0.7) +
  facet_grid(cols = vars(Species)) + # Splits the plot by Species
  labs(
    title = "Distribution of Sepal Width", 
    subtitle = "Faceted Histogram",
    x = "Sepal Width", 
    y = "Frequency"
  ) +
  theme_light()

# Display plots (optional save command commented out)
print(plot_box)
print(plot_hist)
# ggsave("iris_boxplot.png", plot_box)
# ggsave("iris_histogram.png", plot_hist)

print("Visualization script completed.")
