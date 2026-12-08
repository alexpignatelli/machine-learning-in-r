rm(list = ls())

# Area of a right triangle given the hypotenuse and one acute angle
triangle.area <- function(hypot, angle) {
  base <- hypot * cos(angle * pi / 180)
  height <- hypot * sin(angle * pi / 180)
  area <- base * height / 2
  return(area)
}

area.red <- triangle.area(hypot = 500, angle = 56)
area.blue <- triangle.area(hypot = 800, angle = 45)
area.green <- triangle.area(hypot = 1250, angle = 33)

total.area <- area.red + area.blue + area.green
print(paste("The total area is", round(total.area, 2), "square metres"))
