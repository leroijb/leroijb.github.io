# ============================================================
# BIOCHEM 3D03 | Your Way Project
# Metabolic Dysfunction Figures
# ============================================================

library(ggplot2)

# Create output directory

dir.create(
  "figures",
  showWarnings = FALSE,
  recursive = TRUE
)

# ============================================================
# Website colour scheme
# ============================================================

navy <- "#102B38"
teal <- "#287E78"
text_colour <- "#263B45"
grid_colour <- "#DCE5E8"

# ============================================================
# Updated pyruvate concentrations
# ============================================================

pyruvate_data <- data.frame(
  Sample = c(
    "Blood Pyruvate",
    "Blood Pyruvate",
    "CSF Pyruvate",
    "CSF Pyruvate"
  ),
  Group = c(
    "Normal upper limit",
    "PDCD",
    "Normal upper limit",
    "PDCD"
  ),
  Concentration = c(
    0.12,
    0.76,
    0.15,
    0.47
  )
)

# ============================================================
# Updated lactate concentrations
# ============================================================

lactate_data <- data.frame(
  Sample = c(
    "Blood Lactate",
    "Blood Lactate",
    "CSF Lactate",
    "CSF Lactate"
  ),
  Group = c(
    "Normal upper limit",
    "PDCD",
    "Normal upper limit",
    "PDCD"
  ),
  Concentration = c(
    2.44,
    7.80,
    2.09,
    6.10
  )
)

# ============================================================
# Set plotting order
# ============================================================

pyruvate_data$Sample <- factor(
  pyruvate_data$Sample,
  levels = c(
    "Blood Pyruvate",
    "CSF Pyruvate"
  )
)

lactate_data$Sample <- factor(
  lactate_data$Sample,
  levels = c(
    "Blood Lactate",
    "CSF Lactate"
  )
)

pyruvate_data$Group <- factor(
  pyruvate_data$Group,
  levels = c(
    "Normal upper limit",
    "PDCD"
  )
)

lactate_data$Group <- factor(
  lactate_data$Group,
  levels = c(
    "Normal upper limit",
    "PDCD"
  )
)

# ============================================================
# Shared figure theme
# ============================================================

figure_theme <- theme_minimal(
  base_size = 13,
  base_family = "sans"
) +
  theme(
    plot.title = element_text(
      size = 17,
      face = "bold",
      colour = navy,
      hjust = 0.5,
      margin = margin(b = 20)
    ),

    axis.title.y = element_text(
      size = 13,
      face = "bold",
      colour = text_colour,
      margin = margin(r = 12)
    ),

    axis.title.x = element_blank(),

    axis.text.x = element_text(
      size = 12,
      face = "bold",
      colour = text_colour
    ),

    axis.text.y = element_text(
      size = 11,
      colour = text_colour
    ),

    panel.grid.major.x = element_blank(),

    panel.grid.minor = element_blank(),

    panel.grid.major.y = element_line(
      colour = grid_colour,
      linewidth = 0.5
    ),

    axis.line.x = element_line(
      colour = navy,
      linewidth = 0.5
    ),

    legend.position = "bottom",

    legend.title = element_blank(),

    legend.text = element_text(
      size = 12,
      colour = text_colour
    ),

    legend.margin = margin(t = 12),

    plot.background = element_rect(
      fill = "white",
      colour = NA
    ),

    panel.background = element_rect(
      fill = "white",
      colour = NA
    ),

    plot.margin = margin(
      t = 25,
      r = 30,
      b = 20,
      l = 25
    )
  )

# ============================================================
# Figure 1: Pyruvate concentrations
# ============================================================

pyruvate_plot <- ggplot(
  pyruvate_data,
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

  geom_text(
    aes(
      label = sprintf("%.2f", Concentration)
    ),
    position = position_dodge(width = 0.75),
    vjust = -0.6,
    size = 4,
    colour = navy,
    fontface = "bold"
  ) +

  scale_fill_manual(
    values = c(
      "Normal upper limit" = navy,
      "PDCD" = teal
    )
  ) +

  scale_y_continuous(
    breaks = seq(0, 0.8, by = 0.2),
    limits = c(0, 0.9),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = paste0(
      "Blood and CSF Pyruvate Concentration:\n",
      "Normal vs PDCD"
    ),
    y = "Concentration (mmol/L)"
  ) +

  figure_theme

# ============================================================
# Figure 2: Lactate concentrations
# ============================================================

lactate_plot <- ggplot(
  lactate_data,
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

  geom_text(
    aes(
      label = sprintf("%.2f", Concentration)
    ),
    position = position_dodge(width = 0.75),
    vjust = -0.6,
    size = 4,
    colour = navy,
    fontface = "bold"
  ) +

  scale_fill_manual(
    values = c(
      "Normal upper limit" = navy,
      "PDCD" = teal
    )
  ) +

  scale_y_continuous(
    breaks = seq(0, 8, by = 2),
    limits = c(0, 9),
    expand = expansion(mult = c(0, 0))
  ) +

  labs(
    title = paste0(
      "Blood and CSF Lactate Concentration:\n",
      "Normal vs PDCD"
    ),
    y = "Concentration (mmol/L)"
  ) +

  figure_theme

# ============================================================
# Export figures as SVG
# Uses base R SVG device; svglite is not required
# ============================================================

grDevices::svg(
  filename = "figures/pyruvate-normal-vs-pdcd.svg",
  width = 9,
  height = 5.8,
  bg = "white"
)

print(pyruvate_plot)

dev.off()


grDevices::svg(
  filename = "figures/lactate-normal-vs-pdcd.svg",
  width = 9,
  height = 5.8,
  bg = "white"
)

print(lactate_plot)

dev.off()

# ============================================================
# Verify output
# ============================================================

cat(
  "\nPyruvate figure created:",
  file.exists(
    "figures/pyruvate-normal-vs-pdcd.svg"
  ),
  "\n"
)

cat(
  "Lactate figure created:",
  file.exists(
    "figures/lactate-normal-vs-pdcd.svg"
  ),
  "\n"
)

cat(
  "\nOutput directory:",
  normalizePath("figures"),
  "\n"
)
