# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
restaurant <- data.frame(
  Order_ID = c(1,2,3,4,5),
  Items_Ordered = c(2,5,3,4,2),
  Bill_Amount = c(25,60,35,50,20),
  Dining_Type = c(
    "Dine-In",
    "Takeaway",
    "Dine-In",
    "Delivery",
    "Takeaway"
  )
)

# Question 1 – Histogram of Bill Amount
histogram <- ggplot(
  restaurant,
  aes(x = Bill_Amount)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Bill Amount",
    x = "Bill Amount",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Dining Types
dining_count <- table(
  restaurant$Dining_Type
)

pie(
  dining_count,
  main = "Distribution of Dining Types",
  col = c(
    "orange",
    "lightgreen",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Items Ordered
barplot(
  restaurant$Items_Ordered,
  names.arg = restaurant$Order_ID,
  col = "steelblue",
  xlab = "Order ID",
  ylab = "Items Ordered",
  main = "Items Ordered by Order"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  restaurant,
  aes(
    x = Items_Ordered,
    y = Bill_Amount
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Items Ordered vs Bill Amount",
    x = "Items Ordered",
    y = "Bill Amount"
  )

print(scatter_plot)