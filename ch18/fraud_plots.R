rm(list = ls())

library(openxlsx)

fraud <- read.xlsx("FraudData.xlsx")
features <- c("AgeGroup", "Amount", "PayType", "Zone")
colours <- c(Fraud = "red", OK = "olivedrab2")

# First figure: the classes in the training set
counts <- table(fraud$Outcome)
positions <- barplot(counts, col = colours, ylim = c(0, 400),
                     main = "Outcome of the transactions")
text(positions, counts, counts, pos = 3)

# Second figure: the values of each feature, class by class
# (with 8 panels R shrinks the text: cex = 0.85 enlarges it again)
par(mfrow = c(2, 4), mar = c(9.5, 3, 3, 0.5), cex = 0.85)
for (class in c("Fraud", "OK")) {
  subset <- fraud[fraud$Outcome == class, ]
  for (feature in features) {
    counts <- table(subset[[feature]])
    positions <- barplot(counts, col = colours[class], las = 2,
                         ylim = c(0, 1.2 * max(counts)),
                         main = paste(class, "-", feature))
    text(positions, counts, counts, pos = 3, cex = 0.9)
  }
}
par(mfrow = c(1, 1))
