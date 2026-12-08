rm(list = ls())

N <- as.numeric(readline("Enter the last number to add (positive integer): "))

total <- 0
for (n in 1:N) {
  total <- total + n
}

print(paste("The computed sum is", total))
