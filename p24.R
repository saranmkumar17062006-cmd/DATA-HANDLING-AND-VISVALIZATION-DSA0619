# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
hotel <- data.frame(
  Booking_ID = c(1,2,3,4,5),
  Stay_Nights = c(2,5,3,7,4),
  Guests = c(2,4,1,3,2),
  Room_Type = c(
    "Standard",
    "Deluxe",
    "Standard",
    "Suite",
    "Deluxe"
  )
)

# Question 1 – Histogram of Stay Nights
histogram <- ggplot(
  hotel,
  aes(x = Stay_Nights)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Stay Nights",
    x = "Stay Nights",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart for Room Type Distribution
room_count <- table(
  hotel$Room_Type
)

pie(
  room_count,
  main = "Room Type Distribution",
  col = c(
    "lightgreen",
    "orange",
    "skyblue"
  )
)

# Question 3 – Bar Chart of Guests per Booking
barplot(
  hotel$Guests,
  names.arg = hotel$Booking_ID,
  col = "steelblue",
  xlab = "Booking ID",
  ylab = "Number of Guests",
  main = "Guests per Booking"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  hotel,
  aes(
    x = Guests,
    y = Stay_Nights
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Guests vs Stay Nights",
    x = "Guests",
    y = "Stay Nights"
  )

print(scatter_plot)