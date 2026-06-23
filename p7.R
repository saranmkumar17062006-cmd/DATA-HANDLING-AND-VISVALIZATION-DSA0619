# Install packages if not available
# install.packages(c("ggplot2","plotly","gridExtra"))

library(ggplot2)
library(plotly)
library(gridExtra)

# Dataset
customer_data <- data.frame(
  CustomerID = c(101,102,103,104,105),
  Age = c(25,35,42,28,50),
  Gender = c("Male","Female","Male","Female","Male"),
  Income = c(45000,55000,62000,48000,75000)
)

# -------------------------------
# 1. Bar Chart: Customer Age Distribution
# -------------------------------

p1 <- ggplot(customer_data,
             aes(x=factor(CustomerID),
                 y=Age,
                 fill=Gender)) +
  geom_bar(stat="identity") +
  labs(title="Customer Age Distribution",
       x="Customer ID",
       y="Age") +
  theme_minimal()

print(p1)

# -------------------------------
# 2. Pie Chart: Gender Distribution
# -------------------------------

gender_count <- as.data.frame(table(customer_data$Gender))
colnames(gender_count) <- c("Gender","Count")

pie(gender_count$Count,
    labels=paste(gender_count$Gender,
                 gender_count$Count),
    col=c("lightblue","pink"),
    main="Gender Distribution")

# -------------------------------
# 3. Data Table
# -------------------------------

cat("\nCustomer Demographics Dataset:\n")
print(customer_data)

# Summary Statistics
cat("\nSummary Statistics:\n")
print(summary(customer_data))

# -------------------------------
# 4. Dashboard
# -------------------------------

bar_plot <- ggplotly(p1)

income_plot <- ggplot(customer_data,
                      aes(x=Age,
                          y=Income,
                          color=Gender)) +
  geom_point(size=4) +
  labs(title="Age vs Income")

scatter_plot <- ggplotly(income_plot)

subplot(
  bar_plot,
  scatter_plot,
  nrows = 1,
  titleX = TRUE,
  titleY = TRUE
)
