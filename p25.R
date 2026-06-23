# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
fitness <- data.frame(
  User_ID = c(1,2,3,4,5),
  Steps = c(7000,10000,8500,12000,6500),
  Calories_Burned = c(250,400,320,500,220),
  Active_Minutes = c(40,60,50,75,35)
)

# Create Activity Categories
fitness$Activity_Level <- cut(
  fitness$Steps,
  breaks = c(0,7000,10000,15000),
  labels = c(
    "Low",
    "Moderate",
    "High"
  ),
  include.lowest = TRUE
)

# Question 1 – Histogram of Steps
histogram <- ggplot(
  fitness,
  aes(x = Steps)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Daily Steps",
    x = "Steps",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Activity Levels
activity_count <- table(
  fitness$Activity_Level
)

pie(
  activity_count,
  main = "Activity Level Distribution",
  col = c(
    "orange",
    "lightgreen",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Calories Burned
barplot(
  fitness$Calories_Burned,
  names.arg = fitness$User_ID,
  col = "steelblue",
  xlab = "User ID",
  ylab = "Calories Burned",
  main = "Calories Burned by User"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  fitness,
  aes(
    x = Steps,
    y = Calories_Burned
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Steps vs Calories Burned",
    x = "Steps",
    y = "Calories Burned"
  )

print(scatter_plot)