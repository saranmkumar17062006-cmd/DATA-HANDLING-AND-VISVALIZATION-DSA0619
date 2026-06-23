# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
plant <- data.frame(
  Plant_ID = c(1,2,3,4,5),
  Output = c(120,150,100,170,110),
  Temperature = c(65,70,60,75,62),
  Status = c(
    "Active",
    "Active",
    "Maintenance",
    "Active",
    "Maintenance"
  )
)

# Question 1 – Histogram of Power Output
histogram <- ggplot(
  plant,
  aes(x = Output)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Power Output",
    x = "Output (MW)",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Plant Status
status_count <- table(
  plant$Status
)

pie(
  status_count,
  main = "Plant Status Distribution",
  col = c(
    "lightgreen",
    "orange"
  )
)

# Question 3 – Bar Chart of Temperature by Plant
barplot(
  plant$Temperature,
  names.arg = plant$Plant_ID,
  col = "steelblue",
  xlab = "Plant ID",
  ylab = "Temperature",
  main = "Temperature by Plant"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  plant,
  aes(
    x = Output,
    y = Temperature
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Output vs Temperature",
    x = "Output (MW)",
    y = "Temperature"
  )

print(scatter_plot)