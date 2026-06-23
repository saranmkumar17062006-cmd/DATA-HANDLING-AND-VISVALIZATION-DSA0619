# Install package if required
# install.packages("ggplot2")

library(ggplot2)

# Create Dataset
hospital <- data.frame(
  Patient_ID = c(1,2,3,4,5),
  Age = c(25,40,35,50,29),
  Waiting_Time = c(2,5,1,7,3),
  Appointment_Status = c(
    "Attended",
    "Missed",
    "Attended",
    "Missed",
    "Attended"
  )
)

# Question 1 – Histogram of Patient Ages
histogram <- ggplot(
  hospital,
  aes(x = Age)
) +
  geom_histogram(
    bins = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Patient Ages",
    x = "Age",
    y = "Frequency"
  )

print(histogram)

# Question 2 – Pie Chart for Appointment Status
status_count <- table(
  hospital$Appointment_Status
)

pie(
  status_count,
  main = "Appointment Status Distribution",
  col = c("lightgreen", "orange")
)

# Question 3 – Bar Chart of Waiting Time
barplot(
  hospital$Waiting_Time,
  names.arg = hospital$Patient_ID,
  col = "steelblue",
  xlab = "Patient ID",
  ylab = "Waiting Time (Days)",
  main = "Waiting Time by Patient"
)

# Question 4 – Scatter Plot
scatter_plot <- ggplot(
  hospital,
  aes(
    x = Age,
    y = Waiting_Time
  )
) +
  geom_point(
    color = "red",
    size = 4
  ) +
  labs(
    title = "Age vs Waiting Time",
    x = "Age",
    y = "Waiting Time (Days)"
  )

print(scatter_plot)