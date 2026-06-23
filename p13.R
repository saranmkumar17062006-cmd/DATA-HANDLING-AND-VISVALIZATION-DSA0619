# Install packages if required
# install.packages(c("ggplot2","reshape2"))

library(ggplot2)
library(reshape2)

# Create Dataset
stock <- data.frame(
  Date = as.Date(c("2023-01-01",
                   "2023-01-02",
                   "2023-01-03")),
  Stock_A = c(100, 105, 110),
  Stock_B = c(150, 152, 148),
  Stock_C = c(120, 118, 122)
)

# Question 1 – Line Chart
stock_long <- melt(
  stock,
  id.vars = "Date",
  variable.name = "Company",
  value.name = "Price"
)

line_chart <- ggplot(
  stock_long,
  aes(
    x = Date,
    y = Price,
    color = Company
  )
) +
  geom_line(size = 1.2) +
  geom_point(size = 3) +
  labs(
    title = "Stock Price Trend",
    x = "Date",
    y = "Stock Price"
  )

print(line_chart)

# Question 2 – Daily Percentage Change for Stock A
stock$Percent_Change <- c(
  NA,
  diff(stock$Stock_A) /
    head(stock$Stock_A, -1) * 100
)

bar_chart <- ggplot(
  na.omit(stock),
  aes(
    x = Date,
    y = Percent_Change
  )
) +
  geom_bar(
    stat = "identity",
    fill = "steelblue"
  ) 
  labs(
    title = "Daily Percentage Change - Stock A",
    x = "Date",
    y = "Percentage Change (%)"
  )

print(bar_chart)

# Question 3 – Display Table
print("Stock Price Data Table")
print(stock)