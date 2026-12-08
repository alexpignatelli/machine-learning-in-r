rm(list = ls())

# First person
personal.data.1 <- list(first.name = "Anna", last.name = "Rossi", age = 24)
physical.data.1 <- list(height = 168, weight = 61)
person.1 <- list(personal.data = personal.data.1,
                 physical.data = physical.data.1)

# Second person
personal.data.2 <- list(first.name = "Luca", last.name = "Bianchi", age = 31)
physical.data.2 <- list(height = 181, weight = 77)
person.2 <- list(personal.data = personal.data.2,
                 physical.data = physical.data.2)

print(person.1$personal.data$first.name)
print(person.1$physical.data$weight)

# A list containing the two people
people <- vector(mode = "list", length = 2)
people[[1]] <- person.1
people[[2]] <- person.2

print(people[[2]]$personal.data$last.name)
