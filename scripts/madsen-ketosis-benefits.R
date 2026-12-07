library(ggplot2)

# Create figure directory

dir.create("figures", showWarnings = FALSE)

# Original graph categories

benefits <- c(
  "Seizure control",
  "Developmental outcome",
  "Minimize disease effects",
  "Lower lactate levels",
  "Improve hypotonia",
  "Improve ataxia",
  "Lower risk of stroke"
)

# Approximate percentages from original figure
# Exact values require verification

data <- data.frame(
  Benefit = rep(benefits, each = 2),
  Respondent = rep(c("RDs", "MDs"), 7),
  Percentage = c(
    74, 100,
    70, 70,
    61, 40,
    61, 30,
    30, 50,
    26, 50,
    22, 30
  )
)

data$Benefit <- factor(
  data$Benefit,
  levels = benefits
)

data$Respondent <- factor(
  data$Respondent,
  levels = c("RDs", "MDs")
)

# Generate graph

p <- ggplot(
  data,
  aes(
    x = Benefit,
    y = Percentage,
    fill = Respondent
  )
) +
  geom_col(
    position = position_dodge(width = 0.8),
    width = 0.72
  ) +
  scale_fill_manual(
    values = c(
      "RDs" = "#102B38",
      "MDs" = "#287E78"
    )
  ) +
  scale_y_continuous(
    breaks = seq(0, 100, 20),
    labels = function(x) paste0(x, "%"),
    limits = c(0, 105),
    expand = expansion(mult = c(0, 0))
  ) +
  labs(
    title = "Benefits of Targeting Specific Levels of Ketosis",
    x = NULL,
    y = NULL,
    fill = NULL
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(
      colour = "#102B38",
      face = "bold",
      size = 17,
      hjust = 0.5,
      margin = margin(b = 20)
    ),
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      colour = "#263B45",
      size = 11
    ),
    axis.text.y = element_text(
      colour = "#52636C"
    ),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_line(
      colour = "#DCE5E8"
    ),
    legend.position = "bottom",
    plot.background = element_rect(
      fill = "white",
      colour = NA
    ),
    plot.margin = margin(20, 25, 20, 20)
  )

# Display graph

print(p)

# Export using R's built-in SVG device

grDevices::svg(
  filename = "figures/madsen-ketosis-benefits.svg",
  width = 11,
  height = 7,
  bg = "white"
)

print(p)

dev.off()

# Confirm file location

message(
  "Figure saved to: ",
  normalizePath("figures/madsen-ketosis-benefits.svg")
)
