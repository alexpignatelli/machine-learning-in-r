rm(list = ls())

us.arrests <- read.csv("USArrests.csv")
names(us.arrests)[1] <- "State"
features <- us.arrests[, c("Murder", "Assault", "UrbanPop", "Rape")]
print(head(us.arrests, 3))

# Standardize, then compute the principal components
standardized <- as.data.frame(scale(features))
pca <- prcomp(standardized)
print(summary(pca))
print(round(pca$rotation, 3))

# The new features: one column per principal component
scores <- as.data.frame(pca$x)
scores <- cbind(State = us.arrests$State, scores)
print(head(scores, 3))
