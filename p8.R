# Install packages if required
# install.packages(c("ggplot2","plotly","dplyr"))

library(ggplot2)
library(plotly)
library(dplyr)

# --------------------------------------------------
# Dataset
# --------------------------------------------------

employee_data <- data.frame(
  EmployeeID = c(1,2,3,4,5),
  Department = c("Sales","HR","Marketing","Sales","HR"),
  YearsOfService = c(5,3,7,4,2),
  PerformanceScore = c(85,92,78,90,76)
)

print(employee_data)

# --------------------------------------------------
# 1. Line Chart
# Employee Performance Trend
# --------------------------------------------------

line_chart <- ggplot(employee_data,
                     aes(x=YearsOfService,
                         y=PerformanceScore,
                         color=Department,
                         group=1)) +
  geom_line(linewidth=1) +
  geom_point(size=4) +
  geom_text(aes(label=PerformanceScore),
            vjust=-0.7) +
  labs(
    title="Employee Performance Trend",
    x="Years of Service",
    y="Performance Score"
  ) +
  theme_minimal()

print(line_chart)

# --------------------------------------------------
# 2. Bar Chart
# Distribution of Employees by Department
# --------------------------------------------------

dept_count <- employee_data %>%
  group_by(Department) %>%
  summarise(EmployeeCount=n())

bar_chart <- ggplot(dept_count,
                    aes(x=Department,
                        y=EmployeeCount,
                        fill=Department)) +
  geom_bar(stat="identity") +
  geom_text(aes(label=EmployeeCount),
            vjust=-0.5) +
  labs(
    title="Employees Across Departments",
    x="Department",
    y="Number of Employees"
  ) +
  theme_minimal()

print(bar_chart)

# --------------------------------------------------
# 3. Scatter Plot
# Years of Service vs Performance Score
# --------------------------------------------------

scatter_chart <- ggplot(employee_data,
                        aes(x=YearsOfService,
                            y=PerformanceScore,
                            color=Department)) +
  geom_point(size=5) +
  geom_text(aes(label=EmployeeID),
            vjust=-1) +
  labs(
    title="Years of Service vs Performance Score",
    x="Years of Service",
    y="Performance Score"
  ) +
  theme_minimal()

print(scatter_chart)

# --------------------------------------------------
# Insight
# --------------------------------------------------

correlation <- cor(employee_data$YearsOfService,
                   employee_data$PerformanceScore)

cat("\nCorrelation =", round(correlation,3), "\n")

if(correlation > 0){
  cat("Insight: Positive relationship exists between years of service and performance score.\n")
} else {
  cat("Insight: Negative relationship exists between years of service and performance score.\n")
}

# --------------------------------------------------
# 4. Interactive Dashboard
# (Tableau Equivalent in R)
# --------------------------------------------------

p1 <- ggplotly(line_chart)
p2 <- ggplotly(bar_chart)
p3 <- ggplotly(scatter_chart)

subplot(
  p1,
  p2,
  p3,
  nrows = 2,
  margin = 0.05,
  titleX = TRUE,
  titleY = TRUE
)
