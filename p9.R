# ==========================================
# SET 9 - ONLINE LEARNING ACTIVITY ANALYSIS
# ==========================================

# Install packages if not already installed
# install.packages(c("ggplot2","dplyr","plotly","gridExtra"))

library(ggplot2)
library(dplyr)
library(plotly)
library(gridExtra)

# ------------------------------------------
# Dataset
# ------------------------------------------

learning_data <- data.frame(
  Student_ID = c("L01","L02","L03","L04","L05","L06"),
  Course = c("R","R","SQL","R","R","SQL"),
  Study_Time = c(3.5,4.2,2.0,5.0,2.5,4.0),
  Videos_Watched = c(12,15,8,18,9,14),
  Quiz_Score = c(78,85,65,92,70,88),
  Login_Date = as.Date(c(
    "2025-01-05",
    "2025-01-15",
    "2025-02-08",
    "2025-02-20",
    "2025-03-12",
    "2025-03-25"
  ))
)

print(learning_data)

# ==================================================
# QUESTION 1
# Histogram and Box Plot
# ==================================================

hist_plot <- ggplot(learning_data,
                    aes(x = Quiz_Score)) +
  geom_histogram(
    binwidth = 5,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribution of Quiz Scores",
    x = "Quiz Score",
    y = "Frequency"
  )

print(hist_plot)

box_plot <- ggplot(learning_data,
                   aes(x = Course,
                       y = Quiz_Score,
                       fill = Course)) +
  geom_boxplot() +
  labs(
    title = "Quiz Scores by Course",
    x = "Course",
    y = "Quiz Score"
  )

print(box_plot)

# ==================================================
# QUESTION 2
# Scatter Plot
# ==================================================

scatter_plot <- ggplot(
  learning_data,
  aes(
    x = Study_Time,
    y = Quiz_Score,
    size = Videos_Watched,
    color = Course
  )
) +
  geom_point(alpha = 0.8) +
  labs(
    title = "Study Time vs Quiz Score",
    x = "Study Time (Hours)",
    y = "Quiz Score"
  )

print(scatter_plot)

# ==================================================
# QUESTION 3
# Monthly Average Quiz Score
# ==================================================

monthly_score <- learning_data %>%
  mutate(Month = format(Login_Date,"%Y-%m")) %>%
  group_by(Month) %>%
  summarise(
    Average_Quiz_Score = mean(Quiz_Score)
  )

print(monthly_score)

line_plot <- ggplot(
  monthly_score,
  aes(
    x = Month,
    y = Average_Quiz_Score,
    group = 1
  )
) +
  geom_line(color = "blue", linewidth = 1) +
  geom_point(size = 3, color = "red") +
  labs(
    title = "Monthly Average Quiz Score",
    x = "Month",
    y = "Average Quiz Score"
  )

print(line_plot)

# ==================================================
# QUESTION 4
# Dashboard (Tableau Alternative in R)
# ==================================================

interactive_hist <- ggplotly(hist_plot)
interactive_scatter <- ggplotly(scatter_plot)
interactive_line <- ggplotly(line_plot)

subplot(
  interactive_hist,
  interactive_scatter,
  interactive_line,
  nrows = 3,
  titleX = TRUE,
  titleY = TRUE
)

# ==================================================
# INSIGHTS
# ==================================================

cat("\nINSIGHTS:\n")
cat("1. Histogram shows distribution of quiz scores.\n")
cat("2. Scatter plot indicates students with higher study time generally achieve better quiz scores.\n")
cat("3. Monthly average scores help identify learning performance trends.\n")
cat("4. Interactive dashboard combines all visualizations for exploration.\n")