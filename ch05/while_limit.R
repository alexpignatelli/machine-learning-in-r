rm(list = ls())

# How many consecutive natural numbers, starting from 1,
# must be added for the sum to exceed the limit?
sum.limit <- 2567.89

total <- 0
number <- 0
while (total <= sum.limit) {
  number <- number + 1
  total <- total + number
}

print(paste("Adding the numbers from 1 to", number,
            "gives", total, "which exceeds", sum.limit))
