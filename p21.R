# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
movie <- data.frame(
  Movie_ID = c(1,2,3,4,5),
  Genre = c(
    "Action",
    "Comedy",
    "Drama",
    "Action",
    "Comedy"
  ),
  Rating = c(4.5,3.8,4.2,4.7,3.5),
  Duration = c(120,90,140,130,95)
)

# Question 1 – Histogram of Movie Ratings
histogram <- ggplot(
  movie,
  aes(x = Rating)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Movie Ratings",
    x = "Rating",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart for Genre Distribution
genre_count <- table(movie$Genre)

pie(
  genre_count,
  main = "Genre Distribution",
  col = c(
    "orange",
    "lightgreen",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Average Ratings by Genre
avg_rating <- aggregate(
  Rating ~ Genre,
  data = movie,
  mean
)

barplot(
  avg_rating$Rating,
  names.arg = avg_rating$Genre,
  col = "purple",
  xlab = "Genre",
  ylab = "Average Rating",
  main = "Average Ratings by Genre"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  movie,
  aes(
    x = Duration,
    y = Rating
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Duration vs Rating",
    x = "Duration (Min)",
    y = "Rating"
  )

print(scatter_plot)