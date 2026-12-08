rm(list = ls())

food <- read.csv("food_dataset.csv")
train <- food[food$FoodType != "Unknown", ]      # the ten labelled foods
tomato <- food[food$Ingredient == "Tomato", ]

# Euclidean distance between the tomato and every labelled food
train$Distance <- sqrt((train$Sweetness - tomato$Sweetness)^2 +
                       (train$Crunchiness - tomato$Crunchiness)^2)
train <- train[order(train$Distance), ]
print(train, row.names = FALSE, digits = 3)

# k = 1: the class of the nearest food
print(paste("k = 1:", train$FoodType[1]))

# k = 3: the most frequent class among the three nearest foods
votes <- table(train$FoodType[1:3])
print(votes)
print(paste("k = 3:", names(votes)[which.max(votes)]))
