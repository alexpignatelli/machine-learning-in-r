# Functions used in the examples of the chapter

# Random split of the records into a training set and a test set
# (from the course function split.train.test)
split.train.test <- function(df, test.fraction = 0.2) {
  n.train <- round(nrow(df) * (1 - test.fraction))
  all.rows <- 1:nrow(df)
  train.rows <- sample(all.rows, size = n.train)
  test.rows <- setdiff(all.rows, train.rows)
  return(list(TrainingData = df[train.rows, ], TestData = df[test.rows, ]))
}

# k-nearest neighbours written by hand (Section "The nearest records"):
# for each new record, the most frequent label among the k nearest
# training records
knn.predict <- function(train.x, train.y, new.x, k) {
  predictions <- character(nrow(new.x))
  for (i in 1:nrow(new.x)) {
    # differences from all the training records at once
    differences <- train.x - matrix(new.x[i, ], nrow(train.x), ncol(train.x),
                                    byrow = TRUE)
    distances <- sqrt(rowSums(differences^2))
    votes <- table(train.y[order(distances)[1:k]])
    predictions[i] <- names(votes)[which.max(votes)]
  }
  return(predictions)
}

# Fraction of correct predictions
accuracy <- function(actual, predicted) {
  return(mean(actual == predicted))
}
