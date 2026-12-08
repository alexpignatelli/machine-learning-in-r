rm(list = ls())

library(fastDummies)

df <- read.csv("ml_example.csv", sep = ";")
categorical <- df[, c("D", "E")]
print(head(categorical, 4))

# One 0/1 column for each level of each variable
all.dummies <- dummy_cols(categorical, remove_selected_columns = TRUE)
print(head(all.dummies, 4))

# The first level of each variable can be left out
reduced <- dummy_cols(categorical, remove_first_dummy = TRUE,
                      remove_selected_columns = TRUE)
print(head(reduced, 4))
