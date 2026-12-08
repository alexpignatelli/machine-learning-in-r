rm(list = ls())

source("glucose_functions.R")

x <- glucose.2$Glucose
healthy <- x[glucose.2$Class == "Non-diabetic"]
diabetic <- x[glucose.2$Class == "Diabetic"]
new.measure <- 136

# First idea: the mean of all the observations
mean.threshold <- mean(x)
# Better: the midpoint between the closest points of different classes
x.B <- max(healthy)                      # 124
x.A <- min(diabetic)                     # 143
midpoint <- (x.A + x.B) / 2

print(round(c(Mean = mean.threshold, Midpoint = midpoint), 2))
classify <- function(value, threshold) {
  return(ifelse(value > threshold, "Diabetic", "Non-diabetic"))
}
print(c(WithMean = classify(new.measure, mean.threshold),
        WithMidpoint = classify(new.measure, midpoint)))

par(mfrow = c(1, 2))
plot.glucose(glucose.2, new = new.measure, lines = mean.threshold)
plot.glucose(glucose.2, new = new.measure,
             lines = c(x.B, midpoint, x.A),
             line.colours = c("green3", "blue", "red"))
par(mfrow = c(1, 1))
