# File multiple_outputs.R: contains only function definitions

# Returns the sum and the difference of two numbers in a list
sum.and.difference <- function(x, y) {
  first.output <- x + y
  second.output <- x - y
  result <- list(total = first.output, difference = second.output)
  return(result)
}
