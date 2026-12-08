# Without return(): the value of the last expression is returned
trapezoid.area.implicit <- function(B, b, h) {
  A <- (B + b) * h / 2
}

trapezoid.area.implicit(10, 4, 7)          # nothing is printed!
area <- trapezoid.area.implicit(10, 4, 7)  # but the value is there
area
