words <- c("my", "test", "is", "this")
words
class(words)

# Mixed types: R converts everything to a common type
mixed <- c(1, 2, "seven")
mixed
class(mixed)

c(TRUE, FALSE, 3)   # logical values become numbers: TRUE = 1, FALSE = 0
