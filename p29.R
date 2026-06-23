# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
water <- data.frame(
  Sample_ID = c(1,2,3,4,5),
  pH_Level = c(7.2,6.8,7.5,6.5,7.1),
  Turbidity = c(3,5,2,7,4),
  Quality = c(
    "Good",
    "Fair",
    "Good",
    "Poor",
    "Fair"
  )
)

# Question 1 – Histogram of pH Levels
histogram <- ggplot(
  water,
  aes(x = pH_Level)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of pH Levels",
    x = "pH Level",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Water Quality
quality_count <- table(
  water$Quality
)

pie(
  quality_count,
  main = "Water Quality Distribution",
  col = c(
    "lightgreen",
    "orange",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Turbidity
barplot(
  water$Turbidity,
  names.arg = water$Sample_ID,
  col = "steelblue",
  xlab = "Sample ID",
  ylab = "Turbidity",
  main = "Turbidity by Sample"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  water,
  aes(
    x = pH_Level,
    y = Turbidity
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "pH Level vs Turbidity",
    x = "pH Level",
    y = "Turbidity"
  )

print(scatter_plot)