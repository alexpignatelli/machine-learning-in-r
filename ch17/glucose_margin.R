rm(list = ls())

source("glucose_functions.R")

x <- glucose.2$Glucose
x.A <- min(x[glucose.2$Class == "Diabetic"])       # support vector, 143
x.B <- max(x[glucose.2$Class == "Non-diabetic"])   # support vector, 124

# Decision function f(x) = w x + b
w <- 2 / (x.A - x.B)
b <- -(x.A + x.B) / (x.A - x.B)
f <- function(value) {
  return(w * value + b)
}
print(round(c(w = w, b = b, Margin = (x.A - x.B) / 2,
              MarginWidth = x.A - x.B), 3))

values <- c(x, 136)
result <- data.frame(Glucose = values, f = round(f(values), 3),
                     Class = ifelse(f(values) > 0, "Diabetic",
                                    "Non-diabetic"))
print(result)

# The figure: support vectors, separation point, margin
plot.glucose(glucose.2, lines = c(x.B, (x.A + x.B) / 2, x.A),
             line.colours = c("green3", "blue", "red"))
arrows(x.B, -0.05, (x.A + x.B) / 2, -0.05, code = 3, length = 0.08,
       col = "blue", lwd = 2)
# label to the left of its arrow, where no line passes
text(x.B, -0.05, "margin", col = "blue", pos = 2)
arrows(x.B, -0.075, x.A, -0.075, code = 3, length = 0.08,
       col = "darkorange", lwd = 2)
text(x.A, -0.075, "margin width", col = "darkorange", pos = 4)
text(x.B, 0.02, "support vector", pos = 2, cex = 0.8)
text(x.A, 0.02, "support vector", pos = 4, cex = 0.8)
