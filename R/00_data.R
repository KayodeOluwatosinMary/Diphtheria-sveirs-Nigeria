library(ggplot2)

fit_data <- read.csv("data/diphtheria_fitting_data.csv")
nrow(fit_data)
sum(fit_data$confirmed)
