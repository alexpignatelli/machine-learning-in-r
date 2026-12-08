# Synthetic data for the exercises of Chapters 19-22: 891 passengers of
# an imaginary ship, the Aurora. Sex, class, port of embarkation, age and
# fare are drawn at random; survival depends on them through a logistic
# model (illustrative values). Some ages and two ports are left missing.
rm(list = ls())

library(openxlsx)

set.seed(123)
n <- 891
Class <- sample(c("First", "Second", "Third"), n, replace = TRUE,
                prob = c(0.24, 0.21, 0.55))
Sex <- sample(c("female", "male"), n, replace = TRUE, prob = c(0.35, 0.65))
# G = Genova, N = Napoli, P = Palermo
Embarked <- character(n)
for (i in 1:n) {
  prob <- switch(Class[i], First = c(0.70, 0.25, 0.05),
                 Second = c(0.80, 0.10, 0.10), Third = c(0.65, 0.10, 0.25))
  Embarked[i] <- sample(c("G", "N", "P"), 1, prob = prob)
}
mean.age <- c(First = 38, Second = 30, Third = 25)[Class]
Age <- pmin(pmax(round(rnorm(n, mean.age, 13)), 1), 80)
mean.fare <- c(First = 4.2, Second = 2.9, Third = 2.2)[Class]
Fare <- round(exp(rnorm(n, mean.fare, 0.45)), 2)

# Probability of survival: logistic model of the features
score <- -1.35 + 3.9 * (Sex == "female") +
  c(First = 0.9, Second = 0.3, Third = -0.45)[Class] +
  1.5 * (log(Fare) - 3) -
  ifelse(Sex == "female", 0.03, 0.09) * (Age - 30) -
  2.1 * (Sex == "female" & Class == "Third") + 0.6 * (Embarked == "N")
Survived <- rbinom(n, 1, 1 / (1 + exp(-score)))

passengers <- data.frame(Sex = Sex, Class = Class, Embarked = Embarked,
                         Age = Age, Fare = Fare, Survived = Survived)
passengers$Age[sample(n, 170)] <- NA                  # unknown ages
passengers$Embarked[sample(n, 2)] <- ""               # unknown ports
write.xlsx(passengers, "passengers.xlsx")
print(summary(passengers[, c("Age", "Fare")]))
print(round(prop.table(table(passengers$Sex, passengers$Survived), 1), 3))
print(round(prop.table(table(passengers$Class, passengers$Survived), 1), 3))
print(round(mean(passengers$Survived), 3))
