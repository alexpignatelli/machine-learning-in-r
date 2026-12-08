rm(list = ls())

number <- as.numeric(readline("Enter the number 3: "))

if (number != 3) {
  stop("Maybe it was not clear... I said the number 3")
}

print("Perfect, you entered the number 3")
