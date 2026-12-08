rm(list = ls())

# Grades of the two sections; Renzo is student 7 of section A,
# Lucia is student 8 of section B
section.a <- c(6, 5, 7, 6, 8, 8, 7, 7, 6, 7, 6, 4, 7, 4, 5, 6, 7)
section.b <- c(8, 4, 7, 8, 8, 8, 8, 7, 5, 6, 7, 6, 4, 4, 6, 8, 7, 8, 8, 7)

# Standard deviation with N in the denominator, as in the slides
sd.n <- function(x) {
  return(sqrt(sum((x - mean(x))^2) / length(x)))
}

z.renzo <- (section.a[7] - mean(section.a)) / sd.n(section.a)
z.lucia <- (section.b[8] - mean(section.b)) / sd.n(section.b)
print(round(c(mean(section.a), sd.n(section.a), z.renzo), 2))
print(round(c(mean(section.b), sd.n(section.b), z.lucia), 2))

# scale() standardizes a whole vector, using sd() (N - 1)
z.a <- scale(section.a)
print(round(z.a[7], 2))
print(round(c(mean(z.a), sd(z.a)), 10))
