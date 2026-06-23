# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
airline <- data.frame(
  Passenger_ID = c(1,2,3,4,5),
  Age = c(28,45,33,52,39),
  Flight_Hours = c(2,8,5,10,6),
  Satisfaction = c(
    "High",
    "Medium",
    "High",
    "Low",
    "Medium"
  )
)

# Question 1 – Histogram of Passenger Age
histogram <- ggplot(
  airline,
  aes(x = Age)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Passenger Age Distribution",
    x = "Age",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart for Satisfaction Levels
satisfaction_count <- table(
  airline$Satisfaction
)

pie(
  satisfaction_count,
  main = "Passenger Satisfaction Levels",
  col = c(
    "lightgreen",
    "orange",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Flight Hours
barplot(
  airline$Flight_Hours,
  names.arg = airline$Passenger_ID,
  col = "steelblue",
  xlab = "Passenger ID",
  ylab = "Flight Hours",
  main = "Flight Hours by Passenger"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  airline,
  aes(
    x = Age,
    y = Flight_Hours
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Age vs Flight Hours",
    x = "Age",
    y = "Flight Hours"
  )

print(scatter_plot)