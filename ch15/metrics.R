rm(list = ls())

# Precision, recall and F1 from the four counts of a binary problem
binary.metrics <- function(tp, fp, fn, tn) {
  precision <- tp / (tp + fp)
  recall <- tp / (tp + fn)
  f1 <- 2 * precision * recall / (precision + recall)
  accuracy <- (tp + tn) / (tp + fp + fn + tn)
  return(round(c(Accuracy = accuracy, Precision = precision,
                 Recall = recall, F1 = f1), 3))
}

# 1000 cases, 100 actually positive: the model finds only 10 of them
print(binary.metrics(tp = 10, fp = 0, fn = 90, tn = 900))
