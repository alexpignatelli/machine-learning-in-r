# Functions used in the examples of the chapter (the same of Chapter 16)
library(fastDummies)

# Random split of the records into a training set and a test set
# (from the course function split.train.test)
split.train.test <- function(df, test.fraction = 0.2) {
  n.train <- round(nrow(df) * (1 - test.fraction))
  all.rows <- 1:nrow(df)
  train.rows <- sample(all.rows, size = n.train)
  test.rows <- setdiff(all.rows, train.rows)
  return(list(TrainingData = df[train.rows, ], TestData = df[test.rows, ]))
}

# Dummy variables for the categorical features and standardization of the
# numerical ones (from the course function
# dummyze.and.standardize.train.and.test). Everything is computed on the
# training data and then applied to the test data.
prepare.train.test <- function(train, test, label, categorical) {
  numerical <- setdiff(names(train), c(label, categorical))
  # standardization parameters from the training data only
  means <- colMeans(train[, numerical])
  sds <- apply(train[, numerical], 2, sd)
  # dummy columns defined on the training data
  dummies.train <- dummy_cols(train[, categorical, drop = FALSE],
                              select_columns = categorical,
                              remove_selected_columns = TRUE)
  dummies.test <- dummy_cols(test[, categorical, drop = FALSE],
                             select_columns = categorical,
                             remove_selected_columns = TRUE)
  for (column in setdiff(names(dummies.train), names(dummies.test))) {
    dummies.test[[column]] <- 0              # level absent from the test
  }
  dummies.test <- dummies.test[, names(dummies.train)]  # same columns
  x.train <- cbind(scale(train[, numerical], center = means, scale = sds),
                   dummies.train)
  x.test <- cbind(scale(test[, numerical], center = means, scale = sds),
                  dummies.test)
  return(list(x.train = as.matrix(x.train), y.train = train[[label]],
              x.test = as.matrix(x.test), y.test = test[[label]]))
}

# Fraction of correct predictions
accuracy <- function(actual, predicted) {
  return(mean(as.character(actual) == as.character(predicted)))
}
