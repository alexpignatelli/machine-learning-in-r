rm(list = ls())

obesity <- read.csv("obesity.csv")
features <- c("BMI", "WaistCirc", "WaistHipRatio")
print(head(obesity, 4))
classes <- c("Obese", "NotObese")

# Prior probabilities, means and standard deviations of each class
prior <- table(obesity$Outcome)[classes] / nrow(obesity)
means <- sapply(classes, function(class) {
  colMeans(obesity[obesity$Outcome == class, features])
})
sds <- sapply(classes, function(class) {
  apply(obesity[obesity$Outcome == class, features], 2, sd)
})
print(round(prior, 2))
print(round(means, 3))
print(round(sds, 3))

# A new person: likelihood of each feature in each class
new <- c(BMI = 31, WaistCirc = 98, WaistHipRatio = 0.90)
likelihoods <- dnorm(new, mean = means, sd = sds)   # column by column
dim(likelihoods) <- dim(means)
dimnames(likelihoods) <- dimnames(means)
print(signif(likelihoods, 3))

# Score: prior times the product of the likelihoods
scores <- prior * apply(likelihoods, 2, prod)
print(signif(scores, 3))
print(round(scores / sum(scores), 3))
