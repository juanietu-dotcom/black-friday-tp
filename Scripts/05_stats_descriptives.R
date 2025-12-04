# ============================================================
# 05_stats_descriptives.R
# Objetivo: generar estadísticas descriptivas formales
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

library(dplyr)

# ---- Estadísticos generales de Purchase ----
stats_purchase <- df %>%
  summarise(
    min = min(Purchase),
    q1 = quantile(Purchase, 0.25),
    median = median(Purchase),
    mean = mean(Purchase),
    q3 = quantile(Purchase, 0.75),
    max = max(Purchase),
    sd = sd(Purchase)
  )

write.csv(stats_purchase,
          "output/tables/stats_purchase.csv",
          row.names = FALSE)

print("Estadísticos generales de Purchase guardados en output/tables/")

# ---- Estadísticos por género ----
stats_genero <- df %>%
  group_by(Gender) %>%
  summarise(
    n = n(),
    mean_purchase = mean(Purchase),
    sd_purchase = sd(Purchase)
  )

write.csv(stats_genero,
          "output/tables/stats_genero.csv",
          row.names = FALSE)

print("Estadísticos por género guardados en output/tables/")

# ---- Estadísticos por grupo de edad ----
stats_edad <- df %>%
  group_by(Age) %>%
  summarise(
    n = n(),
    mean_purchase = mean(Purchase),
    sd_purchase = sd(Purchase)
  )

write.csv(stats_edad,
          "output/tables/stats_edad.csv",
          row.names = FALSE)

print("Estadísticos por edad guardados en output/tables/")
