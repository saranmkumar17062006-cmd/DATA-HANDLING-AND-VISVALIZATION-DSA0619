# Install packages if required
# install.packages(c("ggplot2","reshape2","dplyr"))

library(ggplot2)
library(reshape2)
library(dplyr)

# Create Dataset
student <- data.frame(
  Student_ID = c("S1","S2","S3","S4","S5"),
  Age = c(19,21,20,22,23),
  Study_Hours = c(12,8,15,10,7),
  Attendance = c(90,70,95,85,60),
  Test_Score = c(85,70,92,80,65),
  Participation_Score = c(8,7,9,8,6)
)

# Question 1 – Stacked Area Chart
area_data <- melt(
  student,
  id.vars = "Student_ID",
  measure.vars = c(
    "Test_Score",
    "Participation_Score"
  )
)

area_chart <- ggplot(
  area_data,
  aes(
    x = Student_ID,
    y = value,
    fill = variable,
    group = variable
  )
) +
  geom_area(alpha = 0.8) +
  labs(
    title = "Stacked Area Chart of Student Scores",
    x = "Student ID",
    y = "Score"
  )

print(area_chart)

# Question 2 – Boxplot by Attendance Quartiles
student$Attendance_Group <- cut(
  student$Attendance,
  breaks = quantile(
    student$Attendance,
    probs = seq(0,1,0.25)
  ),
  include.lowest = TRUE
)

boxplot_chart <- ggplot(
  student,
  aes(
    x = Attendance_Group,
    y = Study_Hours,
    fill = Attendance_Group
  )
) +
  geom_boxplot() +
  labs(
    title = "Study Hours by Attendance Quartiles",
    x = "Attendance Quartiles",
    y = "Study Hours"
  )

print(boxplot_chart)

# Question 3 – Density Plot
density_plot <- ggplot(
  student,
  aes(
    x = Test_Score
  )
) +
  geom_density(
    fill = "skyblue",
    alpha = 0.7
  ) +
  labs(
    title = "Density Plot of Test Scores",
    x = "Test Score",
    y = "Density"
  )

print(density_plot)