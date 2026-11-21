# =============================================================
# 00_data.R
# Load packages and the NCDC weekly diphtheria data (2023-2025),
# and draw Figure 2 (epidemic curve).
# Run from the project root folder.
# =============================================================

# ---- Packages ----
library(deSolve)
library(ggplot2)

# ---- Load data ----
fit_data <- read.csv("data/diphtheria_fitting_data.csv")

# ---- Quick checks ----
print(dim(fit_data)) # expect 156 7
print(sum(fit_data$confirmed)) # expect 39942
print(tapply(fit_data$confirmed, fit_data$year, sum)) # 13979, 10695, 15268

# ---- Figure 2: weekly confirmed cases ----
fig2 <- ggplot(fit_data, aes(x = week_index, y = confirmed)) +
  geom_col(fill = "#4c78a8", width = 0.85) +
  geom_vline(xintercept = c(52.5, 104.5),
             linetype = "dotted", colour = "grey50") +
  scale_x_continuous(breaks = c(26, 78, 130),
                     labels = c("2023", "2024", "2025"),
                     expand = c(0.01, 0)) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.05))) +
  labs(x = NULL, y = "Weekly confirmed cases") +
  theme_classic(base_size = 11) +
  theme(axis.ticks.x = element_blank())

ggsave("figures/fig2_epidemic_curve.png", fig2,
       width = 7, height = 3.5, dpi = 600, bg = "white")

cat("00_data.R finished: data loaded, Figure 2 saved.\n")
