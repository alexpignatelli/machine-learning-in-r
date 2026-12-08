rm(list = ls())

food <- read.csv("food_dataset.csv")
features <- c("Sweetness", "Crunchiness")
train <- food[food$FoodType != "Unknown", ]
tomato <- food[food$Ingredient == "Tomato", ]

# Standardization parameters from the labelled foods only:
# the tomato is the new record and must not contribute to them
means <- colMeans(train[, features])
sds <- apply(train[, features], 2, sd)
print(round(rbind(means, sds), 3))
train.z <- scale(train[, features], center = means, scale = sds)
tomato.z <- scale(tomato[, features], center = means, scale = sds)

differences <- train.z - matrix(tomato.z, nrow(train.z), 2, byrow = TRUE)
train$Distance <- sqrt(rowSums(differences^2))
train <- train[order(train$Distance), ]
print(train[1:4, ], row.names = FALSE, digits = 3)
for (k in c(1, 3)) {
  votes <- table(train$FoodType[1:k])
  print(paste0("k = ", k, ": ", names(votes)[which.max(votes)]))
}
