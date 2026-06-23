library(ggplot2)
library(reshape2)
library(plotly)

traffic <- data.frame(
  Date = as.Date(c("2023-01-01","2023-01-02","2023-01-03","2023-01-04","2023-01-05")),
  PageViews = c(1500,1600,1400,1650,1800),
  CTR = c(2.3,2.7,2.0,2.4,2.6)
)

# 1. Line Chart
p1 <- ggplot(traffic, aes(Date, PageViews)) +
  geom_line() + geom_point() +
  labs(title="Daily Page Views")
print(p1)

# 2. Bar Chart
p2 <- ggplot(traffic, aes(reorder(Date, CTR), CTR)) +
  geom_bar(stat="identity", fill="steelblue") +
  labs(title="CTR by Date", x="Date", y="CTR (%)")
print(p2)

# 3. Stacked Area Chart
interaction <- data.frame(
  Date = traffic$Date,
  Likes = c(50,60,55,70,80),
  Shares = c(20,25,18,30,35),
  Comments = c(15,18,12,22,25)
)

long <- melt(interaction, id.vars="Date")

ggplot(long, aes(Date, value, fill=variable)) +
  geom_area() +
  labs(title="User Interactions")

# 4. Dashboard
subplot(ggplotly(p1), ggplotly(p2), nrows=2)