min.max <- function(x) {
  return((x - min(x)) / (max(x) - min(x)))
}
x <- c(10, 11, 11, 12, 12, 13, 80)
round(min.max(x), 3)
range(min.max(x))
