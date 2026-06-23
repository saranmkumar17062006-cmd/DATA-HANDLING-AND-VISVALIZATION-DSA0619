# Install packages if required
#install.packages(c("ggplot2","GGally","reshape2"))

library(ggplot2)
library(GGally)
library(reshape2)

# Create Dataset
patient <- data.frame(
  Patient_ID = c("P1","P2","P3","P4","P5"),
  Age = c(25,40,55,35,60),
  BMI = c(22,28,30,26,32),
  BP = c(120,135,145,130,150),
  Cholesterol = c(180,210,240,200,260)
)

# Question 1 – Scatterplot Matrix
scatter_matrix <- ggpairs(
  patient[, c("Age","BMI","BP","Cholesterol")],
  title = "Scatterplot Matrix of Health Indicators"
)
print(scatter_matrix)

# Question 2 – Q-Q Plot for Cholesterol
qqnorm(
  patient$Cholesterol,
  main = "Q-Q Plot of Cholesterol"
)
qqline(
  patient$Cholesterol,
  col = "red"
)

# ECDF Plot
plot(
  ecdf(patient$Cholesterol),
  main = "ECDF of Cholesterol Levels",
  xlab = "Cholesterol",
  ylab = "Cumulative Probability",
  col = "blue"
)

# Question 3 – Average Health Indicators Bar Chart
avg_values <- data.frame(
  Indicator = c(
    "Age",
    "BMI",
    "BP",
    "Cholesterol"
  ),
  Average = c(
    mean(patient$Age),
    mean(patient$BMI),
    mean(patient$BP),
    mean(patient$Cholesterol)
  )
)

bar_chart <- ggplot(
  avg_values,
  aes(
    x = Indicator,
    y = Average,
    fill = Indicator
  )
) +
  geom_bar(
    stat = "identity"
  ) +
  labs(
    title = "Average Health Indicators",
    x = "Health Indicator",
    y = "Average Value"
  )

print(bar_chart)