# Functions used in the examples of the chapter (as in Chapter 21)

# Random split of the records into a training set and a test set
# (from the course function split.train.test)
split.train.test <- function(df, test.fraction = 0.2) {
  n.train <- round(nrow(df) * (1 - test.fraction))
  all.rows <- 1:nrow(df)
  train.rows <- sample(all.rows, size = n.train)
  test.rows <- setdiff(all.rows, train.rows)
  return(list(TrainingData = df[train.rows, ], TestData = df[test.rows, ]))
}

# Stratified split: the same fraction of each class goes to the test set
# (from the course function split.train.test.stratified)
split.train.test.stratified <- function(df, label, test.fraction = 0.2) {
  train.rows <- integer(0)
  for (class in unique(df[[label]])) {
    class.rows <- which(df[[label]] == class)
    n.train <- round(length(class.rows) * (1 - test.fraction))
    train.rows <- c(train.rows, class.rows[sample(length(class.rows),
                                                  n.train)])
  }
  test.rows <- setdiff(1:nrow(df), train.rows)
  return(list(TrainingData = df[train.rows, ], TestData = df[test.rows, ]))
}

# Fraction of correct predictions
accuracy <- function(actual, predicted) {
  return(mean(as.character(actual) == as.character(predicted)))
}

# Text columns become factors
to.factors <- function(df) {
  for (column in names(df)) {
    if (is.character(df[[column]])) {
      df[[column]] <- factor(df[[column]])
    }
  }
  return(df)
}

# Passenger data of Chapter 19, without the incomplete records
read.passengers <- function(file = "passengers.xlsx") {
  passengers <- openxlsx::read.xlsx(file)
  complete <- !is.na(passengers$Age) & passengers$Embarked != ""
  passengers <- passengers[complete, ]
  passengers$Survived <- ifelse(passengers$Survived == 1, "Yes", "No")
  return(to.factors(passengers))
}
