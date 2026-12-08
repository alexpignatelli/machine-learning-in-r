rm(list = ls())

food <- read.csv("food_dataset.csv")
print(food)

# One colour and one symbol for each food type; the tomato is a cross
types <- c("Fruit", "Vegetable", "Protein", "Unknown")
colours <- c("red", "darkgreen", "blue", "black")
symbols <- c(16, 17, 15, 4)
index <- match(food$FoodType, types)

plot(food$Sweetness, food$Crunchiness, col = colours[index],
     pch = symbols[index], cex = 1.5, lwd = 2, xlim = c(0, 11),
     ylim = c(0, 11), xlab = "Sweetness", ylab = "Crunchiness",
     main = "Foods by sweetness and crunchiness")
# Position of each name (1 below, 2 left, 3 above, 4 right): in the
# crowded centre the names go on different sides of their points; the
# kiwi, surrounded on all four sides, gets its name up and to the left
label.pos <- c(Apple = 3, Banana = 3, Bacon = 3, Cheese = 3, Carrot = 3,
               Celery = 3, Pepper = 3, Zucchini = 2, Onion = 1, Tomato = 4)
others <- food$Ingredient != "Kiwi"
text(food$Sweetness[others], food$Crunchiness[others],
     food$Ingredient[others], pos = label.pos[food$Ingredient[others]],
     cex = 0.8)
text(4.9, 4.22, "Kiwi", adj = c(1, 0), cex = 0.8)
legend("topleft", legend = c("Fruit", "Vegetable", "Protein", "Tomato"),
       col = colours, pch = symbols, bty = "n")
