rm(list = ls())

source("glucose_functions.R")

threshold <- 126                         # clinical threshold (mg/dL)
new.measures <- c(98, 150)

par(mfrow = c(1, 2))
plot.glucose(glucose.1, lines = threshold)
plot.glucose(glucose.1, new = new.measures, lines = threshold)
par(mfrow = c(1, 1))

print(ifelse(new.measures > threshold, "Diabetic", "Non-diabetic"))
