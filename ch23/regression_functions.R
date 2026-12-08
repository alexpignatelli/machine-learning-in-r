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

# Root mean squared error
rmse <- function(actual, predicted) {
  return(sqrt(mean((actual - predicted)^2)))
}
