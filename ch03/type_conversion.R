rm(list = ls())

numeric.value <- 12.34
string.value <- "14.52"

# This instruction raises an error (that is why it is commented out)
# sum.values <- string.value + numeric.value

# Explicit type conversion
sum.values <- as.numeric(string.value) + numeric.value
print(sum.values)

joined.explicit <- paste(string.value, as.character(numeric.value))
print(joined.explicit)

# Implicit type conversion: paste converts numbers into strings
joined.implicit <- paste(string.value, numeric.value)
print(joined.implicit)
