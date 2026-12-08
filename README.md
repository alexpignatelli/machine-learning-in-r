# Machine Learning in R — code and data

*Italiano più sotto.*

This repository contains the R programs and the data files of the book
**Machine Learning in R** by Alessandro Pignatelli. The code is the same
for the English and the Italian edition of the book.

## Contents

| Folder | Chapter |
|---|---|
| `ch01` | Introduction to Programming and to the R Language |
| `ch02` | First Steps with R and RStudio |
| `ch03` | Variables, Data Types and Input/Output |
| `ch04` | Vectors |
| `ch05` | Conditions and Loops |
| `ch06` | Random Numbers and Plots |
| `ch07` | Factors, Lists and Functions |
| `ch08` | Matrices and Data Frames |
| `ch09` | What Is Machine Learning |
| `ch10` | How a Model Learns |
| `ch11` | Mathematical Tools: Indices, Spaces and Distances |
| `ch12` | Preparing the Data |
| `ch13` | Features: Extraction, PCA and Selection |
| `ch14` | From the Derivative to Gradient Descent |
| `ch15` | Evaluating a Model |
| `ch16` | k-Nearest Neighbours |
| `ch17` | Support Vector Machines |
| `ch18` | Probability, Bayes' Theorem and Categorical Naive Bayes |
| `ch19` | Probability Density and Gaussian Naive Bayes |
| `ch20` | Decision Trees |
| `ch21` | Ensembles: Bagging and Random Forest |
| `ch22` | A Single Interface: the caret Package |
| `ch23` | Linear Regression |
| `ch24` | Clustering |
| `ch25` | Neural Networks |
| `data` | The datasets used in the book |

## How to run the programs

1. Install R (the results in the book were obtained with R 4.5.1) and,
   if you like, RStudio.
2. Install the packages used in the second part of the book:

   ```r
   install.packages(c("openxlsx", "fastDummies", "class", "Rfast",
                      "kernlab", "e1071", "rpart", "partykit",
                      "randomForest", "caret", "cluster", "nnet",
                      "neuralnet"))
   ```

   For the transfer learning example of Chapter 25 you also need
   `install.packages(c("torch", "torchvision", "coro", "jpeg"))`; on first
   use `torch` downloads its computing library (about 1–2 GB).
3. The programs read the data files from the R working directory (see
   Chapter 2). Set the working directory to the folder of the chapter and
   copy there the data files it needs from `data/`.

Some programs use functions defined in other files of the same folder,
loaded with `source()`: keep the files of a chapter together.

## The photos of Chapter 25

The photos of cats and dogs are not included. Download the file
`images.tar.gz` (about 800 MB) of the Oxford-IIIT Pet Dataset from
<https://www.robots.ox.ac.uk/~vgg/data/pets/>, put it in the working
directory and run `ch25/make_cats_dogs_folders.R`: it creates the folder
`cats_and_dogs` with the training, validation and test images. Training
takes about 40 minutes on an ordinary processor.

## Data and license

`iris.csv`, `iris.xlsx` and `USArrests.csv` are classic public domain
datasets, cited in the book. All the other data files are simulated. The
code is released under the MIT License and the data under CC BY 4.0: see
`LICENSE`.

---

# Machine Learning in R — codice e dati

Questo repository contiene i programmi R e i file di dati del libro
**Machine Learning in R** di Alessandro Pignatelli. Il codice è lo stesso
per l'edizione italiana e per quella inglese.

## Contenuto

Ogni cartella `chNN` contiene i programmi del capitolo NN (l'elenco dei
titoli è nella tabella sopra); la cartella `data` contiene i dataset
usati nel libro.

## Come eseguire i programmi

1. Installate R (i risultati del libro sono stati ottenuti con R 4.5.1)
   e, se volete, RStudio.
2. Installate i pacchetti usati nella seconda parte del libro con il
   comando `install.packages(...)` riportato sopra. Per l'esempio di
   transfer learning del Capitolo 25 servono anche `torch`,
   `torchvision`, `coro` e `jpeg`; al primo uso `torch` scarica la sua
   libreria di calcolo (circa 1–2 GB).
3. I programmi leggono i file di dati dalla cartella di lavoro di R (vedi
   il Capitolo 2). Impostate come cartella di lavoro quella del capitolo
   e copiateci i file di dati che servono, presi da `data/`.

Alcuni programmi usano funzioni definite in altri file della stessa
cartella, caricate con `source()`: tenete insieme i file di un capitolo.

## Le foto del Capitolo 25

Le foto di cani e gatti non sono incluse. Scaricate il file
`images.tar.gz` (circa 800 MB) dell'Oxford-IIIT Pet Dataset da
<https://www.robots.ox.ac.uk/~vgg/data/pets/>, mettetelo nella cartella
di lavoro ed eseguite `ch25/make_cats_dogs_folders.R`: lo script crea la
cartella `cats_and_dogs` con le immagini di training, validation e test.
L'addestramento dura circa 40 minuti su un normale processore.

## Dati e licenza

`iris.csv`, `iris.xlsx` e `USArrests.csv` sono dataset classici di
pubblico dominio, citati nel libro. Tutti gli altri file di dati sono
simulati. Il codice è distribuito con licenza MIT e i dati con licenza
CC BY 4.0: vedi `LICENSE`.
