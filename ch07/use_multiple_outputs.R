rm(list = ls())

# Load the functions defined in another file (in the working directory)
source("multiple_outputs.R")

outputs <- sum.and.difference(2, 3)
print(outputs$total)
print(outputs$difference)
