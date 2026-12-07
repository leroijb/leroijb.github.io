library(ggplot2)

# Create figure directory

dir.create("figures", showWarnings = FALSE)

# ==========================================
# PYRUVATE CONCENTRATION DATA
# ==========================================

pyruvate <- data.frame(
  Sample = c(
    "Blood Pyruvate",
    "Blood Pyruvate",
    "CSF Pyruvate",
    "CSF Pyruvate"
  ),
  Group = c(
    "Normal",
    "PDCD",
    "Normal",
    "PDCD"
  ),
  Concentration = c(
    0.16,
    0.76,
    0.19,
    0.47
  )
)

pyruvate$Sample <- factor(
  pyruvate$Sample,
  levels = c(
    "Blood Pyruvate",
    "CSF Pyruvate"
  )
)

# ==========================================
# LACTATE CONCENTRATION DATA
# ==========================================

lactate <- data.frame(
  Sample = c(
    "Blood Lactate",
    "Blood Lactate",
    "CSF Lactate",
    "CSF Lactate"
  ),
  Group = c(
    "Normal",
    "PDCD",
    "Normal",
    "PDCD"
  ),
  Concentration = c(
    2.0,
    7.8,
    2.4,
    6.1
  )
)

lactate$Sample <- factor(
  lactate$Sample,
  levels = c(
    "Blood Lactate",
    "CSF Lactate"
  )
)

# Preserve original group order

pyruvate$Group <- factor(
  pyruvate$Group,
  levels = c("Normal", "PDCD")
)

lactate$Group <- factor(
  lactate$Group,
  levels = c("Normal", "PDCD")
)

# ==========================================
# SHARED WEBSITE COLOURS
# ==========================================

group_colours <- c(
  "Normal" = "#287E78",
  "PDCD" = "#B44B4B"
)

# ==========================================
# SHARED GRAPH THEME
# ==========================================

website_theme <- theme_minimal(
  base_size = 14
) +
  theme(
    plot.title = element_text(
      colour = "#102B38",
      face = "bold",
      size = 17,
      hjust = 0.5,
      margin = margin(b = 25)
    ),
    axis.title.y = element_text(
      colour = "#263B45",
      size = 13,
      margin = margin(r = 15)
    ),
    axis.text.x = element_text(
      colour = "#263B45",
      size = 13
    ),
    axis.text.y = element_text(
      colour = "#52636C",
      size = 12
    ),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_line(
      colour = "#DCE5E8"
    ),
    axis.line.x = element_line(
      colour = "#A6B6BF"
    ),
    legend.position = "bottom",
    legend.title = element_blank(),
    legend.text = element_text(
      size = 13,
      colour = "#263B45"
    ),
    plot.background = element_rect(
      fill = "white",
      colour = NA
    ),
    plot.margin = margin(
      25, 30, 20, 25
    )
  )

# ==========================================
# FIGURE 1: PYRUVATE
# ==========================================

p_pyruvate <- ggplot(
  pyruvate,
  aes(
    x = Sample,
    y = Concentration,
    fill = Group
  )
) +
  geom_col(
    position = position_dodge(width = 0.75),
    width = 0.68
  ) +
  scale_fill_manual(
    values = group_colours
  ) +
  scale_y_continuous(
    breaks = seq(0, 0.8, 0.2),
    limits = c(0, 0.85),
    expand = expansion(mult = c(0, 0))
  ) +
  labs(
    title = paste(
      "Blood and CSF Pyruvate Concentration:",
      "Normal vs PDCD",
      sep = "\n"
    ),
    x = NULL,
    y = "Concentration (mmol/L)"
  ) +
  website_theme

# Display pyruvate graph

print(p_pyruvate)

# Save pyruvate graph

grDevices::svg(
  filename = "figures/pyruvate-normal-vs-pdcd.svg",
  width = 9,
  height = 6,
  bg = "white"
)

print(p_pyruvate)

dev.off()

# ==========================================
# FIGURE 2: LACTATE
# ==========================================

p_lactate <- ggplot(
  lactate,
  aes(
    x = Sample,
    y = Concentration,
    fill = Group
  )
) +
  geom_col(
    position = position_dodge(width = 0.75),
    width = 0.68
  ) +
  scale_fill_manual(
    values = group_colours
  ) +
  scale_y_continuous(
    breaks = seq(0, 8, 2),
    limits = c(0, 8.5),
    expand = expansion(mult = c(0, 0))
  ) +
  labs(
    title = paste(
      "Blood and CSF Lactate Concentration:",
      "Normal vs PDCD",
      sep = "\n"
    ),
    x = NULL,
    y = "Concentration (mmol/L)"
  ) +
  website_theme

# Display lactate graph

print(p_lactate)

# Save lactate graph

grDevices::svg(
  filename = "figures/lactate-normal-vs-pdcd.svg",
  width = 9,
  height = 6,
  bg = "white"
)

print(p_lactate)

dev.off()

# ==========================================
# CONFIRM OUTPUT FILES
# ==========================================

message(
  "Pyruvate figure saved to: ",
  normalizePath(
    "figures/pyruvate-normal-vs-pdcd.svg"
  )
)

message(
  "Lactate figure saved to: ",
  normalizePath(
    "figures/lactate-normal-vs-pdcd.svg"
  )
)
