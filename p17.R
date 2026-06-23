# Install packages if required
# install.packages(c("ggplot2","reshape2"))

library(ggplot2)
library(reshape2)

# Create Dataset
vehicle <- data.frame(
  Vehicle_ID = c("V1","V2","V3","V4","V5"),
  Engine_Size = c(1.5,2.0,3.0,2.5,1.8),
  Horsepower = c(110,150,250,200,130),
  Fuel_Efficiency = c(18,15,12,14,17),
  Top_Speed = c(180,200,250,220,190),
  Safety_Rating = c(4,5,5,4,3)
)

# Question 1 – Violin Plot
violin_plot <- ggplot(
  vehicle,
  aes(
    x = factor(Safety_Rating),
    y = Fuel_Efficiency,
    fill = factor(Safety_Rating)
  )
) +
  geom_violin(trim = FALSE) +
  labs(
    title = "Fuel Efficiency by Safety Rating",
    x = "Safety Rating",
    y = "Fuel Efficiency (km/l)"
  )

print(violin_plot)

# Question 2 – Scatter Plot
scatter_plot <- ggplot(
  vehicle,
  aes(
    x = Horsepower,
    y = Top_Speed,
    color = Engine_Size
  )
) +
  geom_point(size = 4) +
  labs(
    title = "Horsepower vs Top Speed",
    x = "Horsepower",
    y = "Top Speed (km/h)"
  )

print(scatter_plot)

# Question 3 – Correlation Heatmap
numeric_data <- vehicle[
  ,
  c(
    "Engine_Size",
    "Horsepower",
    "Fuel_Efficiency",
    "Top_Speed",
    "Safety_Rating"
  )
]

corr_matrix <- cor(numeric_data)

corr_df <- melt(corr_matrix)

heatmap <- ggplot(
  corr_df,
  aes(
    Var1,
    Var2,
    fill = value
  )
) +
  geom_tile() +
  geom_text(
    aes(
      label = round(value, 2)
    )
  ) +
  labs(
    title = "Correlation Heatmap"
  )

print(heatmap)