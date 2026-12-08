rm(list = ls())

df <- read.csv("sales.csv", sep = ";")
print(dim(df))
print(head(df, 3))

# The price and promotion combinations in the history
print(table(df$Price, df$Promo))
