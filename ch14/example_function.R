# The function used in the examples of this chapter and its derivative
f <- function(x) {
  return(2.5 * x^4 - 4.9 * x^3 - 0.3 * x^2 + 5.3 * x + 1.5)
}
df.dx <- function(x) {
  return(10 * x^3 - 14.7 * x^2 - 0.6 * x + 5.3)
}
