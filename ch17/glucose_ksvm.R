rm(list = ls())

library(kernlab)
source("glucose_functions.R")

x <- matrix(glucose.2$Glucose)
y <- factor(glucose.2$Class, levels = c("Non-diabetic", "Diabetic"))

# Linear SVM; a very large C does not tolerate errors (hard margin)
model <- ksvm(x, y, kernel = "vanilladot", C = 1000, scaled = FALSE)

print(glucose.2$Glucose[SVindex(model)])            # support vectors
new <- matrix(c(124, 133.5, 136, 143))
print(data.frame(Glucose = new[, 1],
                 f = round(predict(model, new, type = "decision")[, 1], 3),
                 Class = predict(model, new)))
