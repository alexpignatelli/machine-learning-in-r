# Synthetic data for the Gaussian Naive Bayes example: 1000 people,
# 160 obese and 840 not obese, with three features drawn from a
# Gaussian distribution in each class (illustrative values)
rm(list = ls())

set.seed(123)
n.obese <- 160
n.not.obese <- 840
obesity <- data.frame(
  BMI = round(c(rnorm(n.obese, 33, 3), rnorm(n.not.obese, 24, 3)), 1),
  WaistCirc = round(c(rnorm(n.obese, 105, 8), rnorm(n.not.obese, 85, 8)), 1),
  WaistHipRatio = round(c(rnorm(n.obese, 0.95, 0.07),
                          rnorm(n.not.obese, 0.85, 0.06)), 2),
  Outcome = rep(c("Obese", "NotObese"), c(n.obese, n.not.obese)))
obesity <- obesity[sample(nrow(obesity)), ]          # shuffle the rows
write.csv(obesity, "obesity.csv", row.names = FALSE)
print(summary(obesity[, 1:3]))
