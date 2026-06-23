# Install packages if needed
# install.packages(c("ggplot2","plotly"))

library(ggplot2)
library(plotly)

# Dataset
employee_data <- data.frame(
  EmployeeID = 1:5,
  Department = c("Sales","HR","Marketing","Sales","HR"),
  YearsOfService = c(5,3,7,4,2),
  PerformanceScore = c(85,92,78,90,76)
)

# 1. Line Chart
p1 <- ggplot(employee_data,
             aes(x = YearsOfService,
                 y = PerformanceScore,
                 color = Department,
                 group = Department)) +
  geom_line() +
  geom_point(size = 3) +
  labs(title = "Employee Performance Trend",
       x = "Years of Service",
       y = "Performance Score")
print(p1)

# 2. Bar Chart
dept_count <- as.data.frame(table(employee_data$Department))
colnames(dept_count) <- c("Department","Count")

p2 <- ggplot(dept_count,
             aes(x = Department,
                 y = Count,
                 fill = Department)) +
  geom_bar(stat = "identity") +
  labs(title = "Employees by Department",
       x = "Department",
       y = "Number of Employees")
print(p2)

# 3. Scatter Plot
p3 <- ggplot(employee_data,
             aes(x = YearsOfService,
                 y = PerformanceScore,
                 color = Department)) +
  geom_point(size = 4) +
  labs(title = "Years of Service vs Performance Score",
       x = "Years of Service",
       y = "Performance Score")
print(p3)

cat("\nInsight: Performance scores do not strictly increase with years of service. Other factors may influence performance.\n")

# 4. Interactive Dashboard
subplot(
  ggplotly(p1),
  ggplotly(p2),
  nrows = 2,
  titleY = TRUE,
  titleX = TRUE
)
