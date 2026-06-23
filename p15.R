# Install packages if required
# install.packages(c("ggplot2","dplyr","zoo"))

library(ggplot2)
library(dplyr)
library(zoo)

# Create Dataset
student <- data.frame(
  Student_ID = c("S01","S02","S03","S04","S05","S06"),
  Gender = c("Male","Female","Male",
             "Female","Male","Female"),
  Study_Hours = c(2.0,3.5,1.5,4.0,2.8,3.0),
  Attendance = c(78,90,70,95,85,92),
  Math_Score = c(62,80,55,90,72,82),
  Science_Score = c(65,85,58,92,74,86),
  Exam_Date = c(
    "2025-01-10",
    "2025-01-10",
    "2025-02-12",
    "2025-02-12",
    "2025-03-15",
    "2025-03-15"
  )
)

# Question 1 – Histogram and Boxplot
histogram <- ggplot(
  student,
  aes(x = Math_Score)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Histogram of Math Scores",
    x = "Math Score",
    y = "Frequency"
  )

print(histogram)

boxplot_chart <- ggplot(
  student,
  aes(
    x = Gender,
    y = Science_Score,
    fill = Gender
  )
) +
  geom_boxplot() +
  labs(
    title = "Science Score by Gender",
    x = "Gender",
    y = "Science Score"
  )

print(boxplot_chart)

# Question 2 – Scatter Plot with Regression Line
scatter_plot <- ggplot(
  student,
  aes(
    x = Study_Hours,
    y = Math_Score,
    color = Gender
  )
) +
  geom_point(size = 4) +
  geom_smooth(
    method = "lm",
    se = FALSE
  ) +
  labs(
    title = "Study Hours vs Math Score",
    x = "Study Hours",
    y = "Math Score"
  )

print(scatter_plot)

# Question 3 – Monthly Average Math Score
student$Exam_Date <-
  as.Date(student$Exam_Date)

student$Month <-
  format(student$Exam_Date, "%Y-%m")

monthly_avg <-
  student %>%
  group_by(Month) %>%
  summarise(
    Avg_Math =
      mean(Math_Score)
  )

monthly_avg$Moving_Avg <-
  rollmean(
    monthly_avg$Avg_Math,
    k = 2,
    fill = NA
  )

line_chart <- ggplot(
  monthly_avg,
  aes(
    x = Month,
    y = Avg_Math,
    group = 1
  )
) +
  geom_line(color = "blue") +
  geom_point(size = 3) +
  geom_line(
    aes(
      y = Moving_Avg
    ),
    color = "red"
  ) +
  labs(
    title = "Monthly Average Math Score Trend",
    x = "Month",
    y = "Average Math Score"
  )

print(line_chart)