# Operational forecast with the parameters found by the training
source("sales_model.R")
new.prices <- c(1.55, 1.85, 1.85)
new.promo <- c(0, 0, 1)
round(sales.model(new.prices, new.promo, 975, -2.05, 1.8))
