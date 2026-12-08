weather <- factor(c("sunny", "rainy", "rainy", "sunny", "cloudy"))
weather
levels(weather)          # the allowed categories, in alphabetical order
as.integer(weather)      # the integer codes stored internally

# A value that is not among the levels becomes NA
weather[6] <- "foggy"
weather

# To allow a new category, add it to the levels first
levels(weather) <- c(levels(weather), "foggy")
weather[6] <- "foggy"
weather
