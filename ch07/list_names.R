student <- list(first.name = "Anna", last.name = "Rossi", birth.year = 2001)

names(student)
student$last.name            # access by name with $
student[["birth.year"]]      # same as student$birth.year

print(paste("The", names(student)[2], "is", student$last.name))
