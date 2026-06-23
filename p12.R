# Install package if not available
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
inventory <- data.frame(
  Product_ID = c(1, 2, 3),
  Product_Name = c("Product A", "Product B", "Product C"),
  Quantity = c(250, 175, 300),
  Price = c(20, 15, 18)
)

# Question 1 – Bar Chart
bar_chart <- ggplot(inventory,
                    aes(x = Product_Name,
                        y = Quantity,
                        fill = Product_Name)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Quantity Available by Product",
    x = "Product Name",
    y = "Quantity Available"
  )

print(bar_chart)

# Question 2 – Stacked Bar Chart
stack_chart <- ggplot(inventory,
                      aes(x = "Inventory",
                          y = Quantity,
                          fill = Product_Name)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Stacked Product Quantity Chart",
    x = "Inventory",
    y = "Quantity"
  )

print(stack_chart)

# Question 3 – Display Table
print("Product Inventory Table")
print(inventory)