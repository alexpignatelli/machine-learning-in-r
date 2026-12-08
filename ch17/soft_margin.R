rm(list = ls())

library(kernlab)
source("glucose_functions.R")

x <- matrix(glucose.3$Glucose)
y <- factor(glucose.3$Class, levels = c("Non-diabetic", "Diabetic"))

par(mfrow = c(3, 1), mar = c(4, 4, 3, 1))
plot.glucose(glucose.3)
for (C in c(1, 0.001)) {
  model <- ksvm(x, y, kernel = "vanilladot", C = C, scaled = FALSE)
  w <- sum(coef(model)[[1]] * xmatrix(model)[[1]])
  b <- b(model)
  # f(x) = w x - b is 0 at the boundary and -1, +1 at the margins
  limits <- round((b + c(-1, 0, 1)) / w, 2)
  errors <- sum(predict(model, x) != y)
  print(paste0("C = ", C, ": boundary ", limits[2], ", margins ",
               limits[1], " and ", limits[3], ", support vectors ",
               nSV(model), ", training errors ", errors))
  plot.glucose(glucose.3, lines = limits,
               line.colours = c("green3", "blue", "red"))
  text(58, 0.07, paste("C =", C), pos = 4, font = 2)
}
par(mfrow = c(1, 1))
