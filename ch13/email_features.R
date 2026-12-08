rm(list = ls())

email <- "YOU WON! Click here www.prize-example.com to get your FREE prize"

words <- strsplit(email, " ")[[1]]     # the words, split at the spaces
print(words)

n.words <- length(words)
n.links <- sum(startsWith(words, "www.") | startsWith(words, "http"))
n.upper <- sum(words == toupper(words) & words != tolower(words))
n.free <- sum(tolower(words) == "free")

print(c(Words = n.words, Links = n.links,
        UpperPercent = round(100 * n.upper / n.words),
        Free = n.free))
