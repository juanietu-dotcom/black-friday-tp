# ============================================================
# 03_outliers_missing.R
# Objetivo: analizar datos faltantes y outliers
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

# ---- Datos faltantes ----
missing_summary <- colSums(is.na(df))
print("Cantidad de NA por columna:")
print(missing_summary)

# ---- Outliers en Purchase ----
print("Resumen estadístico de Purchase:")
summary(df$Purchase)

# Boxplot de Purchase
boxplot(df$Purchase, 
        main = "Boxplot de Purchase", 
        col = "lightblue")

# Guardar tabla de NA
write.csv(missing_summary,
          "output/tables/missing_summary.csv",
          row.names = TRUE)

print("Resumen de NA guardado en output/tables/")



