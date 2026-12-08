rm(list = ls())

number <- as.numeric(readline("Enter a number: "))

if (number < 10) {
  if (number %% 2 == 0) {
    print("The number is less than 10 and even")
  } else {
    print("The number is less than 10 and odd")
  }
} else {
  if (number %% 2 == 0) {
    print("The number is greater than or equal to 10 and even")
  } else {
    print("The number is greater than or equal to 10 and odd")
  }
}
