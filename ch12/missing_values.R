rm(list = ls())

df <- read.csv("ml_example.csv", sep = ";")

# How many values are missing in each column
print(colSums(is.na(df)))

# First option: remove the incomplete records
complete.df <- na.omit(df)
print(paste("Complete records:", nrow(complete.df), "out of", nrow(df)))

# Second option: replace the missing values with the median
imputed.df <- df
for (column in c("A", "B", "C")) {
  missing <- is.na(imputed.df[, column])
  imputed.df[missing, column] <- median(imputed.df[, column], na.rm = TRUE)
}
print(colSums(is.na(imputed.df[, c("A", "B", "C")])))
