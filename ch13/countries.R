# Cities and borders of the three imaginary countries (coordinates in km)
planaria <- data.frame(
  City = c("Valdora", "PortoSelva", "CastelBruno", "MonteRiva", "Lunapiana",
           "RoccaFerro", "Marisola", "Boscochiaro", "Fiumenera",
           "AureliaNuova", "Ghirlanda", "Sassofonte"),
  Northing = c(120, 70, 155, 210, 45, 95, 21, 135, 185, 60, 240, 40),
  Easting = c(80, 25, 140, 95, 110, 170, 60, 30, 45, 155, 160, 140))
planaria.border <- data.frame(
  Easting = c(0, 15, 55, 100, 140, 180, 210, 220, 200, 170, 120, 80, 35),
  Northing = c(0, 120, 210, 240, 280, 260, 190, 120, 60, 20, 35, 10, 25))

straight <- data.frame(
  City = c("CapoNord", "ValleAlta", "RivaLunga", "PianaSottile",
           "FonteChiara", "BorgoLinea", "TorreSerena", "CampoLargo",
           "PortoStretto", "SelvaDritta", "PonteChiaro", "FaroSud"),
  Northing = c(620, 560, 505, 445, 385, 325, 270, 205, 150, 95, 55, 20),
  Easting = c(24, 22, 26, 25, 23, 27, 21, 24, 26, 22, 25, 23))
straight.border <- data.frame(Easting = c(15, 32, 34, 30, 16, 14),
                              Northing = c(5, 5, 330, 650, 650, 330))

oblique <- data.frame(
  City = c("BorgoUno", "PietraChiara", "RivaBassa", "FonteMezza",
           "TorreLinea", "CampoObliquo", "PonteDiagonale", "SelvaLieve",
           "PortoAlto", "CrestaNord", "ValleSottile", "CapoUltimo"),
  Northing = c(105, 160, 175, 240, 265, 320, 360, 380, 445, 470, 500, 510),
  Easting = c(110, 150, 185, 230, 270, 315, 350, 390, 430, 465, 495, 515))
oblique.border <- data.frame(Easting = c(70, 120, 550, 500),
                             Northing = c(120, 70, 510, 560))

# Draws the border of a country, its cities and their names
# (label.pos: position of each name, 4 = right, 3 = above, 2 = left)
draw.country <- function(cities, border, title, label.pos = 4) {
  plot(cities$Easting, cities$Northing, type = "n", asp = 1,
       xlim = range(border$Easting, cities$Easting),
       ylim = range(border$Northing, cities$Northing),
       xlab = "Easting (km)", ylab = "Northing (km)", main = title)
  polygon(border$Easting, border$Northing, col = "grey92", border = "grey40")
  points(cities$Easting, cities$Northing, pch = 19, col = "dodgerblue3")
  text(cities$Easting, cities$Northing, cities$City, pos = label.pos,
       cex = 0.7)
}
