rm(list = ls())

# Right triangles given the hypotenuse (m) and one acute angle (degrees)
hypot.red <- 500
angle.red <- 56
base.red <- hypot.red * cos(angle.red * pi / 180)
height.red <- hypot.red * sin(angle.red * pi / 180)
area.red <- base.red * height.red / 2

hypot.blue <- 800
angle.blue <- 45
base.blue <- hypot.blue * cos(angle.blue * pi / 180)
height.blue <- hypot.blue * sin(angle.blue * pi / 180)
area.blue <- base.blue * height.blue / 2

hypot.green <- 1250
angle.green <- 33
base.green <- hypot.green * cos(angle.green * pi / 180)
height.green <- hypot.green * sin(angle.green * pi / 180)
area.green <- base.green * height.green / 2

total.area <- area.red + area.blue + area.green
print(paste("The total area is", round(total.area, 2), "square metres"))
