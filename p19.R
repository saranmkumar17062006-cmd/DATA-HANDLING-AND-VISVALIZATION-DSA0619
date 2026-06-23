# Install packages if required
# install.packages(c("ggplot2","dplyr"))

library(ggplot2)
library(dplyr)

# Create Dataset
mobile <- data.frame(
  User_ID = c("U01","U02","U03","U04","U05","U06"),
  Gender = c("Male","Female","Male",
             "Female","Male","Female"),
  Age = c(20,22,19,21,23,20),
  Screen_Time = c(4.5,6.0,3.2,7.1,2.8,5.4),
  App_Usage_Count = c(18,25,12,30,10,22),
  Data_Used = c(2.4,3.8,1.6,4.5,1.2,3.1),
  Satisfaction = c(3,5,3,5,2,4),
  Usage_Date = c(
    "2025-01-08",
    "2025-01-08",
    "2025-02-11",
    "2025-02-11",
    "2025-03-14",
    "2025-03-14"
  )
)

# Question 1 – Histogram and Density Plot
hist_density <- ggplot(
  mobile,
  aes(x = Screen_Time)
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
    title = "Screen Time Distribution",
    x = "Screen Time (hrs)",
    y = "Density"
  )

print(hist_density)

# Question 2 – Scatter Plot and Correlation
scatter_plot <- ggplot(
  mobile,
  aes(
    x = Data_Used,
    y = Screen_Time
  )
) +
  geom_point(
    color = "blue",
    size = 4
  ) +
  geom_smooth(
    method = "lm",
    se = FALSE,
    color = "red"
  ) +
  labs(
    title = "Data Used vs Screen Time",
    x = "Data Used (GB)",
    y = "Screen Time (hrs)"
  )

print(scatter_plot)

# Correlation
correlation <- cor(
  mobile$Data_Used,
  mobile$Screen_Time
)

print(paste(
  "Correlation:",
  round(correlation, 2)
))

# Question 3 – Average Satisfaction by Gender
avg_sat <- mobile %>%
  group_by(Gender) %>%
  summarise(
    Avg_Satisfaction =
      mean(Satisfaction)
  )

bar_chart <- ggplot(
  avg_sat,
  aes(
    x = Gender,
    y = Avg_Satisfaction,
    fill = Gender
  )
) +
  geom_bar(
    stat = "identity"
  ) +
  geom_text(
    aes(
      label = round(
        Avg_Satisfaction,
        1
      )
    ),
    vjust = -0.5
  ) +
  labs(
    title = "Average Satisfaction by Gender",
    x = "Gender",
    y = "Average Satisfaction"
  )

print(bar_chart)