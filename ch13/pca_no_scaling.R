us.arrests <- read.csv("USArrests.csv")
features <- us.arrests[, c("Murder", "Assault", "UrbanPop", "Rape")]
round(sapply(features, sd), 2)
pca.raw <- prcomp(features)                  # without standardization
round(pca.raw$rotation[, 1], 3)
round(summary(pca.raw)$importance[2, ], 4)   # proportion of variance
