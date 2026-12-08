rm(list = ls())

double.value <- function(x) {
  result <- 2 * x      # result exists only inside the function
  return(result)
}

y <- double.value(5)
y
exists("result")       # result is not visible outside the function
