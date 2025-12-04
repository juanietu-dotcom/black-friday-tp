# ============================================================
# 06_inferential_analysis.R
# Objetivo: test de hipótesis sobre diferencias de medias
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

# ---- Test t: diferencia de gasto entre hombres y mujeres ----

t_test_result <- t.test(Purchase ~ Gender, 
                        data = df,
                        alternative = "two.sided")

print("Resultado del test t de diferencias de medias:")
print(t_test_result)

# Guardar resultados del t-test
capture.output(t_test_result, 
               file = "output/tables/t_test_genero.txt")

print("Test t guardado en output/tables/t_test_genero.txt")
