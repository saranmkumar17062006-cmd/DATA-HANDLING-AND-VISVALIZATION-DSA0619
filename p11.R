# Install packages if not available
# install.packages(c("ggplot2","maps","gridExtra"))

library(ggplot2)
library(gridExtra)

# Create Dataset
geo <- data.frame(
  City = c("City A", "City B", "City C"),
  Population = c(500000, 700000, 600000),
  Avg_Temperature = c(75, 68, 80),
  Elevation = c(1000, 800, 1200),
  Longitude = c(78.1, 77.5, 78.8),   # Sample coordinates
  Latitude = c(10.8, 11.2, 10.5)
)

# Question 1 – Map Chart
map_plot <- ggplot(geo,
                   aes(x = Longitude,
                       y = Latitude,
                       label = City)) +
  geom_point(size = 5, color = "blue") +
  geom_text(vjust = -1) +
  labs(
    title = "Geographic Distribution of Cities",
    x = "Longitude",
    y = "Latitude"
  )

print(map_plot)

# Question 2 – Scatter Plot
scatter_plot <- ggplot(
  geo,
  aes(
    x = Avg_Temperature,
    y = Population,
    size = Elevation
  )
) +
  geom_point(color = "red", alpha = 0.7) +
  labs(
    title = "Average Temperature vs Population",
    x = "Average Temperature",
    y = "Population"
  )

print(scatter_plot)

# Question 3 – Display Table
print("Geographic Data Table")
print(geo)