library(ggplot2)
library(plotly)

inventory <- data.frame(
  Product = c("Product A","Product B","Product C","Product D","Product E"),
  Quantity = c(250,175,300,200,220),
  Category = c("Category 1","Category 1","Category 2","Category 2","Category 3"),
  Price = c(20,15,18,22,19)
)

# 1. Bar Chart
p1 <- ggplot(inventory, aes(Product, Quantity, fill=Product)) +
  geom_bar(stat="identity") +
  labs(title="Product Inventory Quantity", x="Product", y="Quantity")
print(p1)

# 2. Stacked Bar Chart
p2 <- ggplot(inventory, aes(Category, Quantity, fill=Product)) +
  geom_bar(stat="identity") +
  labs(title="Inventory by Category")
print(p2)

# 3. Scatter Plot
p3 <- ggplot(inventory, aes(Price, Quantity, color=Product)) +
  geom_point(size=4) +
  labs(title="Price vs Quantity")
print(p3)

cat("Insight: No strong relationship between price and quantity.\n")

# 4. Dashboard
subplot(ggplotly(p1), ggplotly(p2), nrows=2)
