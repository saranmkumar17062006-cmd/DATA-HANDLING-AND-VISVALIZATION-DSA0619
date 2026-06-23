# Install packages if needed
# install.packages(c("ggplot2", "plotly"))

library(ggplot2)
library(plotly)

# Dataset
sales_data <- data.frame(
  Month = c("January","February","March","April","May"),
  Sales = c(15000,18000,22000,20000,23000),
  Advertising_Budget = c(2000,2500,3000,2800,3500)
)

# 1. Line Chart
p1 <- ggplot(sales_data, aes(x = Month, y = Sales, group = 1)) +
  geom_line(color = "blue", linewidth = 1) +
  geom_point(size = 3) +
  labs(title = "Monthly Sales Trend",
       x = "Month",
       y = "Sales ($)")
print(p1)

# 2. Bar Chart
p2 <- ggplot(sales_data, aes(x = Month, y = Sales)) +
  geom_bar(stat = "identity", fill = "skyblue") +
  labs(title = "Monthly Sales Comparison",
       x = "Month",
       y = "Sales ($)")
print(p2)

# 3. Scatter Plot
p3 <- ggplot(sales_data,
             aes(x = Advertising_Budget, y = Sales)) +
  geom_point(size = 4, color = "red") +
  labs(title = "Advertising Budget vs Sales",
       x = "Advertising Budget ($)",
       y = "Sales ($)")
print(p3)

cat("\nInsight: Higher advertising budgets tend to be associated with higher sales.\n")

# 4. Interactive Dashboard
subplot(
  ggplotly(p1),
  ggplotly(p2),
  nrows = 2,
  titleY = TRUE,
  titleX = TRUE
)
