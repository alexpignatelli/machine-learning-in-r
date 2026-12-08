rm(list = ls())

source("sales_model.R")
df <- read.csv("sales.csv", sep = ";")

# Values to try for each parameter
scale.values <- seq(500, 1500, by = 25)
elasticity.values <- seq(-3, -0.5, by = 0.05)
promo.values <- seq(1, 3, by = 0.02)

best.error <- Inf    # larger than any error
for (scale.factor in scale.values) {
  for (elasticity in elasticity.values) {
    for (promo.factor in promo.values) {
      computed <- sales.model(df$Price, df$Promo, scale.factor,
                              elasticity, promo.factor)
      error <- mean.abs.error(computed, df$Sales)
      if (error < best.error) {
        # a better combination: remember it
        best.error <- error
        best.parameters <- c(scale.factor, elasticity, promo.factor)
      }
    }
  }
}

print(paste("Combinations tried:", length(scale.values) *
              length(elasticity.values) * length(promo.values)))
print(paste("Best parameters:", paste(best.parameters, collapse = ", ")))
print(paste("Mean absolute error:", round(best.error, 2)))
