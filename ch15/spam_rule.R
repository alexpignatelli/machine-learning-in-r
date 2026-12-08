rm(list = ls())

# The rule learned from the five training e-mails
is.spam <- function(text) {
  return(grepl("free", tolower(text)))     # TRUE if the text contains "free"
}

new.emails <- c("Download the new game for free",
                "I am sending you the free report you asked me for",
                "Special offer only today",
                "See you at 3 pm")
actual <- c("Spam", "Not spam", "Spam", "Not spam")
predicted <- ifelse(is.spam(new.emails), "Spam", "Not spam")
print(data.frame(Actual = actual, Predicted = predicted))
print(paste("Accuracy on the new e-mails:", mean(actual == predicted)))
