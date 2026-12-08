rm(list = ls())

source("sales_model.R")
df <- read.csv("sales.csv", sep = ";")

attempt.1 <- sales.model(df$Price, df$Promo, 300, -0.5, 5.3)
attempt.2 <- sales.model(df$Price, df$Promo, 850, -1.97, 1.5)
trained <- sales.model(df$Price, df$Promo, 975, -2.05, 1.8)

plot(df$Week, df$Sales, pch = 19, cex = 0.6,
     ylim = range(df$Sales, attempt.1, attempt.2),
     xlab = "Week", ylab = "Sales", main = "Actual and computed sales")
lines(df$Week, attempt.1, col = "red", lty = 2, lwd = 2)
lines(df$Week, attempt.2, col = "dodgerblue3", lty = 3, lwd = 2)
lines(df$Week, trained, col = "forestgreen", lwd = 2)
legend("topright", legend = c("actual", "attempt 1", "attempt 2", "trained"),
       pch = c(19, NA, NA, NA), lty = c(NA, 2, 3, 1),
       col = c("black", "red", "dodgerblue3", "forestgreen"),
       lwd = c(NA, 2, 2, 2), bty = "n", cex = 0.8)
