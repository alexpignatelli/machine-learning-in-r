rm(list = ls())

# Sample space of tossing a coin and rolling a die: all the pairs
space <- expand.grid(Coin = c("Heads", "Tails"), Die = 1:6)
print(nrow(space))                       # 12 equally likely outcomes

# Classical probability: favourable outcomes / possible outcomes
probability <- function(event) {
  return(sum(event) / length(event))
}
heads <- space$Coin == "Heads"
even <- space$Die %% 2 == 0
print(c(Heads = probability(heads), Even = probability(even),
        HeadsAndEven = probability(heads & even)))

# Two dependent events on the same die roll
die <- 1:6
three <- die == 3
odd <- die %% 2 == 1
print(c(Three = probability(three), Odd = probability(odd),
        Product = probability(three) * probability(odd),
        ThreeAndOdd = probability(three & odd)))

# Conditional probabilities: P(Three | Odd) and P(Odd | Three)
print(c(ThreeGivenOdd = probability(three & odd) / probability(odd),
        OddGivenThree = probability(three & odd) / probability(three)))
