addend.1 <- readline("Enter the first addend: ")
addend.2 <- readline("Enter the second addend: ")

# The following line does NOT work: readline returns strings
# total <- addend.1 + addend.2

# This one works
total <- as.numeric(addend.1) + as.numeric(addend.2)

result.message <- paste("The sum of",
                        addend.1,
                        "and",
                        addend.2,
                        "is",
                        total)
print(result.message)
