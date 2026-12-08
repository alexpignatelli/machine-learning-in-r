rm(list = ls())

df <- na.omit(read.csv("ml_example.csv", sep = ";"))
features <- df[, c("A", "B", "C")]

# Squared differences between the first two records, feature by feature
print(round((features[1, ] - features[2, ])^2, 2))

# The same after standardizing each feature
standardized <- as.data.frame(scale(features))
print(round((standardized[1, ] - standardized[2, ])^2, 2))
