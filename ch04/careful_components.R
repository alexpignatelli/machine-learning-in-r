rm(list = ls())

v <- c(1111, 2222, 3333, 4444, 5555, 6666, 7777)
component.index <- 3

print(v[component.index + 1])   # the component AFTER the third: 4444
print(v[component.index] + 1)   # the third component plus one: 3334

# The index can change while the script runs
print(v[component.index])
component.index <- component.index + 1
print(v[component.index])
component.index <- component.index + 1
print(v[component.index])
