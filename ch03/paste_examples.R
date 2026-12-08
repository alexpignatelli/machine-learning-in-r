paste("Hello", "from", "R")              # default separator: a space
paste("Hello", "from", "R", sep = ";")   # a different separator
paste0("sample", 1)                      # no separator at all

# Strings and numbers can be mixed
a <- 2
b <- 3
paste("The sum of", a, "and", b, "is", a + b)
