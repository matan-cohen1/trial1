# iSDL-anxiety figure
rm(list = ls())                               #Clean the Global Environment
cat ("\014")                                  #Clean the R console
if (is.null(dev.list()) == FALSE) dev.off()   #Clean Plots
# iSDL-anxiety figure
rm(list = ls())                               # Clean the Global Environment
cat("\014")                                   # Clean the R console
if (is.null(dev.list()) == FALSE) dev.off()   # Clean Plots
library(ggplot2)

# Create a very gradual asymmetric U-shaped curve
set.seed(123)
x <- seq(-4, 3, length.out = 300)
y <- 0.02*(x + 1)^3 + 0.12*(x - 1)^2 + 0.15*x + 3 + rnorm(300, 0, 0.08)
data <- data.frame(iSDL_effect = x, Anxiety = y)

# Find the approximate y-value at x = 0 (to keep the flat line consistent)
y_at_0 <- data$Anxiety[which.min(abs(data$iSDL_effect - 0))]

# Create a flat segment continuing from x = 0 to x = 3
x_flat <- seq(0, 3, length.out = 100)
y_flat <- rep(y_at_0, 100)
flat_data <- data.frame(iSDL_effect = x_flat, Anxiety = y_flat)

# Plot
p <- ggplot(data, aes(x = iSDL_effect, y = Anxiety)) +
  geom_line(color = "black", size = 1.3) +                   # main curve
  geom_line(data = flat_data, aes(x = iSDL_effect, y = Anxiety), 
            color = "black", size = 1.3, linetype = "dashed") +  # flat extension
  coord_cartesian(ylim = c(2, 6)) +
  labs(
    #title = "Expected Relationship Between Anxiety Level and Magnitude of iSDL Effect",
    x = "Magnitude of iSDL Effect",
    y = "Anxiety Level"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold", size = 18),
    axis.title.x = element_text(size = 24, face = "bold", margin = margin(t = 10)),
    axis.title.y = element_text(size = 24, face = "bold", margin = margin(r = 10)),
    axis.text = element_blank(),
    axis.ticks = element_blank(),
    panel.grid = element_blank(),
    panel.background = element_rect(fill = "white", color = NA),  # ← white panel background
    plot.background = element_rect(fill = "white", color = NA),   # ← white overall background
    axis.line = element_line(color = "black", size = 0.6)
  )

ggsave("C:/Users/Matan Cohen/Desktop/Nord Lab/iSDL paradigm/Presentations/iSDL_anxiety_plot.tiff", plot = p,
       width = 7, height = 5, units = "in", dpi = 600, compression = "lzw")

# white screen figure
blank_plot <- ggplot() +
  theme_void() +
  theme(
    panel.background = element_rect(fill = "white", color = NA),
    plot.background = element_rect(fill = "white", color = NA)
  )
ggsave("C:/Users/Matan Cohen/Desktop/Nord Lab/iSDL paradigm/Presentations/white_background.tiff",
       plot = blank_plot,
       width = 7, height = 5, units = "in",
       dpi = 600, bg = "white", compression = "lzw")

# 'point' 
point <- ggplot() +
  theme_void() +  # removes everything
  annotate("text", x = 0.5, y = 0.5, label = "point", 
           size = 33, fontface = "bold", color = "black") +
  theme(
    panel.background = element_rect(fill = "white", color = NA),
    plot.background = element_rect(fill = "white", color = NA)
  ) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1), expand = FALSE)
# Save it as a TIFF
ggsave("C:/Users/Matan Cohen/Desktop/Nord Lab/iSDL paradigm/Presentations/point.tiff", plot = point,
       width = 7, height = 5, units = "in",
       dpi = 600, bg = "white", compression = "lzw")

# 'vote' 
vote <- ggplot() +
  theme_void() +  # removes everything
  annotate("text", x = 0.5, y = 0.5, label = "vote", 
           size = 33, fontface = "bold", color = "black") +
  theme(
    panel.background = element_rect(fill = "white", color = NA),
    plot.background = element_rect(fill = "white", color = NA)
  ) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1), expand = FALSE)
# Save it as a TIFF
ggsave("C:/Users/Matan Cohen/Desktop/Nord Lab/iSDL paradigm/Presentations/vote.tiff", plot = vote,
       width = 7, height = 5, units = "in",
       dpi = 600, bg = "white", compression = "lzw")

# 'industry'
industry <- ggplot() +
  theme_void() +  # removes everything
  annotate("text", x = 0.5, y = 0.5, label = "industry", 
           size = 33, fontface = "bold", color = "black") +
  theme(
    panel.background = element_rect(fill = "white", color = NA),
    plot.background = element_rect(fill = "white", color = NA)
  ) +
  coord_cartesian(xlim = c(0, 1), ylim = c(0, 1), expand = FALSE)
# Save it as a TIFF
ggsave("C:/Users/Matan Cohen/Desktop/Nord Lab/iSDL paradigm/Presentations/industry.tiff", plot = industry,
       width = 7, height = 5, units = "in",
       dpi = 600, bg = "white", compression = "lzw")
