# ============================================================
# 02_cleaning.R
# Objetivo: limpieza inicial del dataset Black Friday
# ============================================================

# Cargar datos crudos
df_raw <- read.csv("data/raw/BlackFriday.csv")

# Convertir variables categóricas a factor
df_raw$Gender <- as.factor(df_raw$Gender)
df_raw$Age <- as.factor(df_raw$Age)
df_raw$City_Category <- as.factor(df_raw$City_Category)
df_raw$Stay_In_Current_City_Years <- as.factor(df_raw$Stay_In_Current_City_Years)
df_raw$Marital_Status <- as.factor(df_raw$Marital_Status)
df_raw$Occupation <- as.factor(df_raw$Occupation)

# Guardar la versión limpia
write.csv(df_raw, "Data/clean/black_friday_clean.csv", row.names = FALSE)

print("Archivo limpio guardado en data/clean/")



