rm(list = ls())

films <- data.frame(
  Year = c(2022, 2023, 2021, 2024, 2022, 2023, 2024, 2021, 2023, 2024),
  Director = c("Moretti", "Ferri", "Conti", "Greco", "Marino",
               "Galli", "Costa", "Fontana", "Moretti", "Ferri"),
  Budget = c(150, 80, 50, 200, 100, 40, 60, 120, 160, 75),
  Genre = c("Sci-Fi", "Action", "Comedy", "Drama", "Sci-Fi",
            "Action", "Comedy", "Drama", "Sci-Fi", "Action"),
  Duration = c(180, 120, 95, 165, 155, 105, 110, 140, 175, 115),
  Rating = c(92, 55, 88, 70, 95, 40, 85, 65, 90, 50),
  Success = c("Hit", "Flop", "Hit", "Flop", "Hit",
              "Flop", "Hit", "Flop", "Hit", "Flop")
)

features <- films[, 1:6]          # the first six columns
label <- films$Success            # the column to predict
print(names(features))
print(table(label))
