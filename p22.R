# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
library_data <- data.frame(
  User_ID = c(1,2,3,4,5),
  Books_Borrowed = c(2,5,3,6,1),
  Days_Kept = c(10,25,14,30,7),
  Fine_Amount = c(0,15,0,20,0)
)

# Question 1 – Histogram of Books Borrowed
histogram <- ggplot(
  library_data,
  aes(x = Books_Borrowed)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Books Borrowed",
    x = "Books Borrowed",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart for Users With/Without Fine
library_data$Fine_Status <-
  ifelse(
    library_data$Fine_Amount > 0,
    "With Fine",
    "Without Fine"
  )

fine_count <- table(
  library_data$Fine_Status
)

pie(
  fine_count,
  main = "Users With and Without Fine",
  col = c(
    "orange",
    "lightgreen"
  )
)

# Question 3 – Bar Chart of Fine Amount by User
barplot(
  library_data$Fine_Amount,
  names.arg = library_data$User_ID,
  col = "steelblue",
  xlab = "User ID",
  ylab = "Fine Amount",
  main = "Fine Amount by User"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  library_data,
  aes(
    x = Days_Kept,
    y = Fine_Amount
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Days Kept vs Fine Amount",
    x = "Days Kept",
    y = "Fine Amount"
  )

print(scatter_plot)