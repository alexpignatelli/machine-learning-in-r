rm(list = ls())

# Impurity of a node from the counts of its classes
entropy <- function(counts) {
  p <- counts / sum(counts)
  p <- p[p > 0]                 # 0 * log2(0) is taken as 0
  return(-sum(p * log2(p)))
}
gini <- function(counts) {
  p <- counts / sum(counts)
  return(1 - sum(p^2))
}

# Impurity of a split: mean of the impurities of the subsets, each
# weighted by the fraction of records it contains
split.impurity <- function(measure, subset.1, subset.2) {
  n1 <- sum(subset.1)
  n2 <- sum(subset.2)
  return(n1 / (n1 + n2) * measure(subset.1) +
         n2 / (n1 + n2) * measure(subset.2))
}

# The two splits of the example: counts of classes A and B
node.1 <- list(c(50, 50), c(50, 50))
node.2 <- list(c(90, 10), c(10, 90))

# Impurity of each subset
for (node in list(node.1, node.2)) {
  print(round(c(Entropy1 = entropy(node[[1]]), Entropy2 = entropy(node[[2]]),
                Gini1 = gini(node[[1]]), Gini2 = gini(node[[2]])), 3))
}

# Impurity of each split and information gain
parent <- entropy(c(100, 100))            # 100 A and 100 B before the split
for (node in list(node.1, node.2)) {
  h.split <- split.impurity(entropy, node[[1]], node[[2]])
  print(round(c(EntropySplit = h.split,
                GiniSplit = split.impurity(gini, node[[1]], node[[2]]),
                Gain = parent - h.split), 3))
}
