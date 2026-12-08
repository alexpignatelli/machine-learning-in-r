rm(list = ls())

# Example 1: e-mails containing the word "Viagra" (Lantz, 2013)
emails <- matrix(c(4, 16, 1, 79), nrow = 2, byrow = TRUE,
                 dimnames = list(c("Spam", "NotSpam"), c("Yes", "No")))
print(addmargins(emails))
total <- sum(emails)
p.spam <- sum(emails["Spam", ]) / total
p.viagra <- sum(emails[, "Yes"]) / total
p.viagra.given.spam <- emails["Spam", "Yes"] / sum(emails["Spam", ])
p.spam.given.viagra <- p.spam * p.viagra.given.spam / p.viagra   # Bayes
print(c(PSpam = p.spam, PViagra = p.viagra,
        PViagraGivenSpam = p.viagra.given.spam,
        PSpamGivenViagra = p.spam.given.viagra,
        Direct = emails["Spam", "Yes"] / sum(emails[, "Yes"])))

# Example 2: a disease and two symptoms, fever (F) and cough (T)
patients <- matrix(c(45, 15, 10, 30, 15, 75, 45, 765), nrow = 2,
                   byrow = TRUE,
                   dimnames = list(c("Disease", "NoDisease"),
                                   c("FeverCough", "OnlyFever",
                                     "OnlyCough", "None")))
print(addmargins(patients))
total <- sum(patients)
p.m <- sum(patients["Disease", ]) / total
p.ft <- sum(patients[, "FeverCough"]) / total
p.ft.given.m <- patients["Disease", "FeverCough"] /
  sum(patients["Disease", ])
print(c(PM = p.m, PFT = p.ft, PFTGivenM = p.ft.given.m,
        PMGivenFT = p.m * p.ft.given.m / p.ft,
        Direct = patients["Disease", "FeverCough"] /
          sum(patients[, "FeverCough"])))
