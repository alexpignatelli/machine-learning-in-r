rm(list = ls())

# The sales model of Chapter 10, Sales = SF * Price^beta * PF^Promo,
# becomes linear taking the logarithms:
# log(Sales) = log(SF) + beta * log(Price) + log(PF) * Promo
sales <- read.csv("sales.csv", sep = ";")
fit <- lm(log(Sales) ~ log(Price) + Promo, data = sales)
print(round(fit$coefficients, 4))

# Back to the parameters of the original model
coefficients <- fit$coefficients
print(round(c(SF = exp(coefficients[["(Intercept)"]]),
              beta = coefficients[["log(Price)"]],
              PF = exp(coefficients[["Promo"]])), 4))
