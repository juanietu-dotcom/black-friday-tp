setwd("C:/Users/juani/OneDrive/Escritorio/UBA/4to año/Ciencia de Datos/Black Friday TP")
list.files("data/raw")
library(readr)
df_raw <- read_csv("data/raw/BlackFriday.csv")
list.files("data/raw")
df_raw <- read.csv("data/raw/BlackFriday.csv")

str(df_raw)
head(df_raw)
dim(df_raw)


