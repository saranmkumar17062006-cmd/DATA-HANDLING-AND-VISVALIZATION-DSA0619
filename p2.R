# Install packages if needed
# install.packages(c("ggplot2","wordcloud","RColorBrewer"))

library(ggplot2)99
library(wordcloud)
library(RColorBrewer)

# Dataset
customer_data <- data.frame(
  CustomerID = 1:5,
  Age = c(25,30,35,28,40),
  SatisfactionScore = c(4,5,3,4,5)
)

# 1. Histogram of Age
ggplot(customer_data, aes(x = Age)) +
  geom_histogram(binwidth = 5,
                 fill = "lightblue",
                 color = "black") +
  labs(title = "Distribution of Customer Ages",
       x = "Age",
       y = "Frequency")

# 2. Pie Chart
score_count <- table(customer_data$SatisfactionScore)

pie(score_count,
    labels = names(score_count),
    main = "Customer Satisfaction Distribution",
    col = rainbow(length(score_count)))

# 3. Stacked Bar Chart
customer_data$AgeGroup <- cut(
  customer_data$Age,
  breaks = c(20,30,40,50),
  labels = c("20-30","30-40","40-50"),
  include.lowest = TRUE
)

ggplot(customer_data,
       aes(x = AgeGroup,
           fill = factor(SatisfactionScore))) +
  geom_bar() +
  labs(title = "Satisfaction Score by Age Group",
       x = "Age Group",
       y = "Count",
       fill = "Score")

# 4. Word Cloud
feedback <- c(
  "Excellent service",
  "Good support",
  "Excellent product",
  "Fast delivery",
  "Good experience"
)

wordcloud(
  words = feedback,
  scale = c(4,1),
  random.order = FALSE,
  colors = brewer.pal(8,"Dark2")
)
