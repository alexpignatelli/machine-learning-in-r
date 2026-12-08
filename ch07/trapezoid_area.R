trapezoid.area <- function(B, b, h) {
  A <- (B + b) * h / 2
  return(A)
}

trapezoid.area(B = 10, b = 4, h = 7)   # arguments by name
trapezoid.area(10, 4, 7)               # arguments by position
trapezoid.area(h = 7, B = 10, b = 4)   # by name, in any order
