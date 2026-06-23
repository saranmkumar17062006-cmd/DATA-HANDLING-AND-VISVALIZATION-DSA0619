# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
social <- data.frame(
  Post_ID = c(1,2,3,4,5),
  Likes = c(120,200,150,300,180),
  Comments = c(15,30,20,40,25),
  Shares = c(10,20,12,35,18)
)

# Question 1 – Histogram of Likes
histogram <- ggplot(
  social,
  aes(x = Likes)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Likes",
    x = "Likes",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Total Engagement
engagement <- c(
  sum(social$Likes),
  sum(social$Comments),
  sum(social$Shares)
)

labels <- c(
  "Likes",
  "Comments",
  "Shares"
)

pie(
  engagement,
  labels = labels,
  main = "Social Media Engagement Distribution",
  col = c(
    "orange",
    "lightgreen",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Comments by Post
barplot(
  social$Comments,
  names.arg = social$Post_ID,
  col = "steelblue",
  xlab = "Post ID",
  ylab = "Comments",
  main = "Comments by Post"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  social,
  aes(
    x = Likes,
    y = Shares
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Likes vs Shares",
    x = "Likes",
    y = "Shares"
  )

print(scatter_plot)