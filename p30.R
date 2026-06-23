# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
music <- data.frame(
  Song_ID = c(1,2,3,4,5),
  Duration = c(3.5,4.2,3.8,5.0,4.1),
  Streams = c(150,200,180,250,170),
  Genre = c(
    "Pop",
    "Rock",
    "Pop",
    "Hip-Hop",
    "Rock"
  )
)

# Question 1 – Histogram of Song Duration
histogram <- ggplot(
  music,
  aes(x = Duration)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Song Duration",
    x = "Duration (Min)",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart of Genre Distribution
genre_count <- table(
  music$Genre
)

pie(
  genre_count,
  main = "Genre Distribution",
  col = c(
    "orange",
    "lightgreen",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Average Streams by Genre
avg_streams <- aggregate(
  Streams ~ Genre,
  data = music,
  mean
)

barplot(
  avg_streams$Streams,
  names.arg = avg_streams$Genre,
  col = "steelblue",
  xlab = "Genre",
  ylab = "Average Streams (000s)",
  main = "Average Streams by Genre"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  music,
  aes(
    x = Duration,
    y = Streams
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Duration vs Streams",
    x = "Duration (Min)",
    y = "Streams (000s)"
  )

print(scatter_plot)