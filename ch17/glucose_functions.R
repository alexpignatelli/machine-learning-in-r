# Fasting blood glucose (mg/dL) of the examples of the chapter and a
# function that draws them on a line, as in the course slides

# First example: the clinical threshold of 126 mg/dL
glucose.1 <- data.frame(Glucose = c(80, 90, 95, 105, 140, 145, 160),
                        Class = c(rep("Non-diabetic", 4),
                                  rep("Diabetic", 3)))

# Second example: the two classes are closer to each other
glucose.2 <- data.frame(Glucose = c(114, 117, 124, 143, 145, 160, 162),
                        Class = c(rep("Non-diabetic", 3),
                                  rep("Diabetic", 4)))

# Third example: the two classes overlap
glucose.3 <- data.frame(Glucose = c(80, 90, 100, 115, 125,
                                    120, 130, 145, 155, 165),
                        Class = c(rep("Non-diabetic", 5),
                                  rep("Diabetic", 5)))

# Points on a horizontal line; 'new' are new measures (black),
# 'lines' are vertical dashed lines (positions and colours)
plot.glucose <- function(data, new = NULL, lines = NULL,
                         line.colours = "blue") {
  plot(NA, xlim = c(60, 180), ylim = c(-0.1, 0.1),
       xlab = "Blood glucose (mg/dL)", ylab = "",
       main = "Diabetic and non-diabetic")
  segments(70, 0, 170, 0)
  if (!is.null(lines)) {
    abline(v = lines, col = line.colours, lty = 2, lwd = 2)
  }
  colours <- ifelse(data$Class == "Diabetic", "red", "green3")
  points(data$Glucose, rep(0, nrow(data)), pch = 16, cex = 1.6,
         col = colours)
  labels <- c("Non-diabetic", "Diabetic")
  symbols <- c("green3", "red")
  if (!is.null(new)) {
    points(new, rep(0, length(new)), pch = 16, cex = 1.6)
    labels <- c(labels, "New measures")
    symbols <- c(symbols, "black")
  }
  # white background: the dashed lines do not cross the legend text
  legend("topright", legend = labels, col = symbols, pch = 16, bg = "white")
}
