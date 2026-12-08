rm(list = ls())

source("sales_gradient.R")
df <- read.csv("sales.csv", sep = ";")

parameters <- c(300, -0.5, 5.3)
print(sales.mse(parameters, df$Price, df$Promo, df$Sales))
print(sales.gradient(parameters, df$Price, df$Promo, df$Sales))

# Check: numerical derivatives, with a small change h of each parameter
h <- 1e-6
numerical <- numeric(3)
for (i in 1:3) {
  shift <- c(0, 0, 0)
  shift[i] <- h
  mse.plus <- sales.mse(parameters + shift, df$Price, df$Promo, df$Sales)
  mse.minus <- sales.mse(parameters - shift, df$Price, df$Promo, df$Sales)
  numerical[i] <- (mse.plus - mse.minus) / (2 * h)
}
print(numerical)
