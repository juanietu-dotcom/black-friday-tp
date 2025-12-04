# ============================================================
# 08_figuras_finales.R
# Objetivo: generar gráficos finales para el informe
# ============================================================

# Cargar datos limpios
df <- read.csv("data/clean/black_friday_clean.csv")

library(ggplot2)
library(dplyr)

# Crear carpeta figures si no existe
if(!dir.exists("output/figures")) dir.create("output/figures")

# ---- 1. Boxplot de Purchase por género ----
p1 <- ggplot(df, aes(x = Gender, y = Purchase, fill = Gender)) +
  geom_boxplot() +
  scale_fill_manual(values = c("F" = "#FFA8A8", "M" = "#8AB4FF")) +
  labs(
    title = "¿Quién gasta más en Black Friday?",
    subtitle = "Distribución del gasto (Purchase) por género",
    x = "Género",
    y = "Monto gastado (unidades del dataset)",
    caption = "Fuente: Kaggle - Black Friday Sales Dataset"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold"),
    plot.subtitle = element_text(size = 11)
  ) +
  theme_bw()



ggsave("output/figures/boxplot_genero.png", p1, width = 7, height = 5)


# ---- 2. Gasto promedio por edad (barras) ----
gasto_edad <- df %>%
  group_by(Age) %>%
  summarise(mean_purchase = mean(Purchase))

p2 <- ggplot(gasto_edad, aes(x = Age, y = mean_purchase, fill = Age)) +
  geom_col() +
  theme_minimal(base_size = 14) +
  labs(
    title = "Gasto promedio por grupo de edad",
    subtitle = "Diferencias moderadas pero crecientes con la edad",
    x = "Grupo etario",
    y = "Gasto promedio",
    caption = "Fuente: Kaggle - Black Friday Sales Dataset"
  ) +
  scale_fill_brewer(palette = "Blues") +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold")
  ) + 
  theme_bw()



ggsave("output/figures/gasto_por_edad.png", p2, width = 7, height = 5)


# ---- 3. Histograma de Purchase ----
p3 <- ggplot(df, aes(Purchase)) +
  geom_histogram(fill = "#94D0FF", color = "white", bins = 30) +
  theme_minimal(base_size = 14) +
  labs(
    title = "Distribución del gasto en Black Friday",
    subtitle = "El gasto es muy variable entre individuos",
    x = "Monto gastado",
    y = "Frecuencia",
    caption = "Fuente: Kaggle - Black Friday Sales Dataset"
  ) + 
  theme_bw()



ggsave("output/figures/hist_purchase.png", p3, width = 7, height = 5)


print("Gráficos guardados en output/figures/")
