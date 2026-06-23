# Install packages if required
# install.packages(c("ggplot2","reshape2","plotly","dplyr"))

library(ggplot2)
library(reshape2)
library(plotly)
library(dplyr)

# --------------------------------------------------
# Dataset
# --------------------------------------------------

survey_data <- data.frame(
  SurveyID = c(1,2,3,4,5),
  Q1 = c("A","B","C","A","B"),
  Q2 = c("B","A","A","C","B"),
  Q3 = c("C","D","B","C","A")
)

print("Survey Dataset")
print(survey_data)

# --------------------------------------------------
# 1. Grouped Bar Chart
# --------------------------------------------------

q1_freq <- as.data.frame(table(survey_data$Q1))
colnames(q1_freq) <- c("Response","Frequency")

p1 <- ggplot(q1_freq,
             aes(x=Response,
                 y=Frequency,
                 fill=Response)) +
  geom_bar(stat="identity") +
  labs(title="Question 1 Response Distribution",
       x="Response Category",
       y="Frequency") +
  theme_minimal()

print(p1)

# --------------------------------------------------
# 2. Stacked Bar Chart
# --------------------------------------------------

survey_long <- melt(survey_data,
                    id.vars="SurveyID",
                    variable.name="Question",
                    value.name="Response")

p2 <- ggplot(survey_long,
             aes(x=Question,
                 fill=Response)) +
  geom_bar() +
  labs(title="Survey Responses Across Questions",
       x="Questions",
       y="Count") +
  theme_minimal()

print(p2)

# --------------------------------------------------
# 3. Summary Table
# --------------------------------------------------

cat("\nSurvey Response Table\n")
print(survey_data)

cat("\nFrequency Summary\n")

print(table(survey_long$Response))

cat("\nQuestion-wise Summary\n")

print(table(survey_long$Question,
            survey_long$Response))

# --------------------------------------------------
# 4. Interactive Dashboard
# (Alternative to Tableau Dashboard)
# --------------------------------------------------

plot1 <- ggplotly(p1)
plot2 <- ggplotly(p2)

subplot(
  plot1,
  plot2,
  nrows = 2,
  shareX = FALSE,
  shareY = FALSE,
  titleX = TRUE,
  titleY = TRUE
)

# --------------------------------------------------
# Result
# --------------------------------------------------

cat("\nResult:\n")
cat("Survey response data were analyzed using grouped bar charts,\n")
cat("stacked bar charts, summary tables, and an interactive dashboard.\n")
cat("Response patterns and distributions were successfully visualized.\n")