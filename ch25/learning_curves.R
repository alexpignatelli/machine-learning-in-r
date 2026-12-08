rm(list = ls())

# History saved by transfer_learning.R
history <- read.csv("transfer_learning_history.csv")
best <- history$epoch[which.min(history$val.loss)]

par(mfrow = c(1, 2))
plot(history$epoch, history$train.loss, type = "b", pch = 16, col = "blue",
     ylim = range(history[, c("train.loss", "val.loss")]), xlab = "Epoch",
     ylab = "Loss (binary cross-entropy)", main = "Loss")
lines(history$epoch, history$val.loss, type = "b", pch = 17, col = "red")
segments(best, par("usr")[3], best, history$val.loss[best], lty = 2,
         col = "gray40")
legend("topright", legend = c("Training", "Validation"),
       col = c("blue", "red"), pch = c(16, 17), lty = 1, bty = "n")
plot(history$epoch, history$train.acc, type = "b", pch = 16, col = "blue",
     ylim = range(history[, c("train.acc", "val.acc")]), xlab = "Epoch",
     ylab = "Accuracy", main = "Accuracy")
lines(history$epoch, history$val.acc, type = "b", pch = 17, col = "red")
segments(best, par("usr")[3], best, history$val.acc[best], lty = 2,
         col = "gray40")
legend("right", legend = c("Training", "Validation"),
       col = c("blue", "red"), pch = c(16, 17), lty = 1, bty = "n")
par(mfrow = c(1, 1))
