# ==========================================
# SET 6 : PRODUCT SALES ANALYSIS
# Complete Program for all 4 Questions
# ==========================================

# Install packages if required
# install.packages(c("ggplot2","reshape2","plotly","gridExtra"))

library(ggplot2)
library(reshape2)
library(plotly)
library(gridExtra)

# ------------------------------------------
# Dataset
# ------------------------------------------

sales_data <- data.frame(
  Product = c("Product A","Product B","Product C"),
  January = c(2000,1500,1200),
  February = c(2200,1800,1400),
  March = c(2400,1600,1100)
)

print("Product Sales Dataset")
print(sales_data)

# ------------------------------------------
# Question 1
# Grouped Bar Chart
# ------------------------------------------

sales_long <- melt(sales_data,
                   id.vars = "Product",
                   variable.name = "Month",
                   value.name = "Sales")

p1 <- ggplot(sales_long,
             aes(x = Product,
                 y = Sales,
                 fill = Month)) +
  geom_bar(stat = "identity",
           position = "dodge") +
  labs(title = "Quarterly Product Sales Comparison",
       x = "Products",
       y = "Sales Amount") +
  theme_minimal()

print(p1)

# ------------------------------------------
# Question 2
# Stacked Area Chart
# ------------------------------------------

p2 <- ggplot(sales_long,
             aes(x = Month,
                 y = Sales,
                 fill = Product,
                 group = Product)) +
  geom_area(alpha = 0.7) +
  labs(title = "Sales Trend Across Months",
       x = "Month",
       y = "Sales") +
  theme_minimal()

print(p2)

# ------------------------------------------
# Question 3
# Tabular Summary
# ------------------------------------------

cat("\n=================================\n")
cat("Sales Data Table\n")
cat("=================================\n")
print(sales_data)

cat("\nSummary Statistics\n")
print(summary(sales_data[,2:4]))

# Total Sales by Product
sales_data$TotalSales <-
  sales_data$January +
  sales_data$February +
  sales_data$March

cat("\nTotal Sales by Product\n")
print(sales_data[,c("Product","TotalSales")])

# ------------------------------------------
# Question 4
# Interactive Dashboard (R Alternative
# for Tableau Dashboard)
# ------------------------------------------

interactive_bar <- ggplotly(p1)
interactive_area <- ggplotly(p2)

subplot(
  interactive_bar,
  interactive_area,
  nrows = 2,
  shareX = FALSE,
  titleX = TRUE,
  titleY = TRUE
)

# ------------------------------------------
# Insights
# ------------------------------------------

cat("\n=================================\n")
cat("INSIGHTS\n")
cat("=================================\n")
cat("1. Product A shows the highest sales among all products.\n")
cat("2. Product B has moderate sales performance.\n")
cat("3. Product C has the lowest sales during the quarter.\n")
cat("4. Monthly sales trends can be observed using the area chart.\n")
cat("5. The interactive dashboard provides combined visualization for analysis.\n")
