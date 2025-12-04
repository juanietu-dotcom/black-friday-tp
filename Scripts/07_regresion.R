# ============================================================
# 07_regresion.R
# Objetivo: modelo de regresión para Purchase
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

# Nos aseguramos de que las variables relevantes sean factores
df$Gender <- as.factor(df$Gender)
df$Age <- as.factor(df$Age)
df$City_Category <- as.factor(df$City_Category)
df$Marital_Status <- as.factor(df$Marital_Status)
df$Occupation <- as.factor(df$Occupation)
df$Stay_In_Current_City_Years <- as.factor(df$Stay_In_Current_City_Years)

# ---- Modelo de regresión lineal ----
# Purchase en función de género + controles
modelo <- lm(Purchase ~ Gender + Age + City_Category +
               Marital_Status + Occupation + Stay_In_Current_City_Years,
             data = df)

summary(modelo)

# Guardar resultados en un .txt
capture.output(summary(modelo),
               file = "output/tables/regresion_purchase.txt")

print("Resultados de la regresión guardados en output/tables/regresion_purchase.txt")
