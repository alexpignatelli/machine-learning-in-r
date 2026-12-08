rm(list = ls())

number <- as.numeric(readline("Enter a number: "))

if (number %% 5 == 0 && number %% 2 == 0) {
  print("The number is even and a multiple of 5")
} else {
  print("The number is NOT both even and a multiple of 5")
}
