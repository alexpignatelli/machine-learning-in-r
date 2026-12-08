rm(list = ls())

source("sales_model.R")
df <- read.csv("sales.csv", sep = ";")

# First attempt: initial values of the parameters
df$Attempt1 <- sales.model(df$Price, df$Promo, 300, -0.5, 5.3)
# Second attempt: parameters changed
df$Attempt2 <- sales.model(df$Price, df$Promo, 850, -1.97, 1.5)

print(paste("Mean absolute error, attempt 1:",
            round(mean.abs.error(df$Attempt1, df$Sales), 1)))
print(paste("Mean absolute error, attempt 2:",
            round(mean.abs.error(df$Attempt2, df$Sales), 1)))

# One week for each of the first three periods, rounded for printing
df$Attempt1 <- round(df$Attempt1)
df$Attempt2 <- round(df$Attempt2)
print(df[c(1, 11, 21), ])
