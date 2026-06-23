# Install packages if required
# install.packages(c("ggplot2","dplyr"))

library(ggplot2)
library(dplyr)

# Create Dataset
energy <- data.frame(
  Sector = c("Residential","Commercial","Industrial",
             "Residential","Commercial","Industrial"),
  Region = c("North","South","West",
             "East","North","South"),
  Month = c("Jan","Jan","Feb","Feb","Mar","Mar"),
  Temperature = c(15,24,20,18,28,30),
  Units_Consumed = c(320,540,880,350,610,920),
  Cost = c(2100,3600,5900,2300,4100,6200),
  Renewable_Usage = c(22,18,12,25,20,15),
  Peak_Hours = c(4,6,8,5,7,9)
)

# Question 1 – Histogram and Density Plot
hist_density <- ggplot(
  energy,
  aes(x = Units_Consumed)
) +
  geom_histogram(
    aes(y = ..density..),
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  geom_density(
    color = "red",
    linewidth = 1.2
  ) +
  labs(
    title = "Histogram and Density Plot of Units Consumed",
    x = "Units Consumed (kWh)",
    y = "Density"
  )

print(hist_density)

# Question 2 – Scatter Plot
scatter_plot <- ggplot(
  energy,
  aes(
    x = Temperature,
    y = Units_Consumed,
    size = Peak_Hours
  )
) +
  geom_point(
    color = "blue",
    alpha = 0.6
  ) +
  labs(
    title = "Temperature vs Units Consumed",
    x = "Temperature (°C)",
    y = "Units Consumed (kWh)"
  )

print(scatter_plot)

# Question 3 – Average Renewable Usage by Sector
avg_usage <- energy %>%
  group_by(Sector) %>%
  summarise(
    Avg_Renewable =
      mean(Renewable_Usage)
  )

bar_chart <- ggplot(
  avg_usage,
  aes(
    x = Sector,
    y = Avg_Renewable,
    fill = Sector
  )
) +
  geom_bar(
    stat = "identity"
  ) +
  labs(
    title = "Average Renewable Usage by Sector",
    x = "Sector",
    y = "Average Renewable Usage (%)"
  )

print(bar_chart)