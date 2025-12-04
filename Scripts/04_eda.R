# ============================================================
# 04_eda.R
# Objetivo: análisis exploratorio (EDA) del dataset Black Friday
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

# ---- 1. Estructura general ----
print("Dimensiones del dataset:")
print(dim(df))

print("Estructura del dataset:")
str(df)

# ---- 2. Resumen de Purchase ----
print("Resumen descriptivo de Purchase:")
summary(df$Purchase)

# Guardar descriptivos de Purchase
descriptivos_purchase <- data.frame(
  estadistico = c("Min", "Q1", "Mediana", "Media", "Q3", "Max"),
  valor = as.numeric(summary(df$Purchase)[c("Min.", "1st Qu.", "Median", "Mean", "3rd Qu.", "Max.")])
)

write.csv(descriptivos_purchase,
          "output/tables/descriptivos_purchase.csv",
          row.names = FALSE)

# ---- 3. Gasto promedio por género ----
gasto_genero <- aggregate(Purchase ~ Gender, data = df, FUN = mean)
print("Gasto promedio por género:")
print(gasto_genero)

write.csv(gasto_genero,
          "output/tables/gasto_promedio_genero.csv",
          row.names = FALSE)

# ---- 4. Gasto promedio por grupo de edad ----
gasto_edad <- aggregate(Purchase ~ Age, data = df, FUN = mean)
print("Gasto promedio por grupo de edad:")
print(gasto_edad)

write.csv(gasto_edad,
          "output/tables/gasto_promedio_edad.csv",
          row.names = FALSE)

# ---- 5. Gráficos básicos ----

# Histograma de Purchase
hist(df$Purchase,
     main = "Histograma de Purchase",
     xlab = "Monto gastado",
     breaks = 30)

# Boxplot de Purchase por género
boxplot(Purchase ~ Gender,
        data = df,
        main = "Purchase por género",
        xlab = "Género",
        ylab = "Monto gastado")
