rm(list = ls())

set.seed(123)
# Three bootstrap samples of a dataset with 10 records: sampling with
# replacement, each sample as large as the original dataset
for (b in 1:3) {
  sampled <- sample(1:10, size = 10, replace = TRUE)
  print(sampled)
  print(paste("Records left out (out-of-bag):",
              paste(setdiff(1:10, sampled), collapse = " ")))
}

# On a large dataset, the fraction of distinct records in a sample
n <- 10000
sampled <- sample(1:n, size = n, replace = TRUE)
print(c(Distinct = length(unique(sampled)) / n, Theory = 1 - exp(-1)))
