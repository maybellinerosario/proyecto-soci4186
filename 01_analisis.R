library(tidyverse)
library(readxl)
library(stringr)

datos <- read_excel("../datos/Inventory_and_Site_Info.xlsx")

datos <- datos %>%
  mutate(
    Sitio = str_extract(
      `Site and Prov:`,
      "Canas|Monserrate|Toita|Borinquén|Los Indios|Santa Elena|Esperanza|Sardinero|Santiago|Llanos Tuna|Collores|Hacienda Grande"
    )
  )

table(datos$Sitio, useNA = "ifany")

datos <- datos %>%
  mutate(
    Estilo_preliminar = coalesce(
      na_if(str_trim(`ECK assignment`), ""),
      na_if(str_trim(`Style according to excavation (Rouse 1952) or YPM catalog notes`), "")
    )
  )

table(datos$Estilo_preliminar, useNA = "ifany")

datos <- datos %>%
  mutate(
    Estilo_principal = case_when(
      str_detect(Estilo_preliminar,
                 regex(" or |\\?|^Mostly", ignore_case = TRUE)) ~ NA_character_,
      str_detect(Estilo_preliminar, "^Chica") ~ "Chica",
      str_detect(Estilo_preliminar, "^Capa") ~ "Capa",
      str_detect(Estilo_preliminar, "^Cuevas") ~ "Cuevas",
      str_detect(Estilo_preliminar, "^Esperanza") ~ "Esperanza",
      str_detect(Estilo_preliminar, "^Hacienda Grande") ~ "Hacienda Grande",
      str_detect(Estilo_preliminar, "^Monserrate") ~ "Monserrate",
      str_detect(Estilo_preliminar, "^Ostiones") ~ "Ostiones",
      str_detect(Estilo_preliminar, "^Santa Elena") ~ "Santa Elena",
      str_detect(Estilo_preliminar, "^Boca Chica") ~ "Boca Chica",
      TRUE ~ NA_character_
    )
  )

table(datos$Estilo_principal, useNA = "ifany")

tabla_sitios <- datos %>%
  group_by(Sitio) %>%
  summarise(
    Registros = n(),
    Clasificados = sum(!is.na(Estilo_principal)),
    Diversidad = n_distinct(Estilo_principal, na.rm = TRUE),
    Estilos_por_10 = if_else(
      Clasificados > 0,
      round(Diversidad / Clasificados * 10, 2),
      NA_real_
    ),
    .groups = "drop"
  ) %>%
  arrange(desc(Estilos_por_10))

print(tabla_sitios, n = 12)
cor(
  tabla_sitios$Clasificados,
  tabla_sitios$Diversidad,
  method = "spearman"
)

# Grafica de barras

grafica_barras <- ggplot(tabla_sitios,
                         aes(x = reorder(Sitio, Diversidad),
                             y = Diversidad)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  geom_text(aes(label = Diversidad), hjust = -0.3) +
  scale_y_continuous(
    breaks = 0:5,
    limits = c(0, 6)
  ) +
  labs(
    x = "Sitio arqueológico",
    y = "Número de estilos diferentes"
  ) +
  theme_minimal()

print(grafica_barras)


# Grafica circular

clasificacion <- datos %>%
  mutate(
    Estado = if_else(
      is.na(Estilo_principal),
      "Sin clasificar",
      "Clasificados"
    )
  ) %>%
  count(Estado) %>%
  mutate(Porcentaje = n / sum(n) * 100)

grafica_circular <- ggplot(clasificacion,
                           aes(x = "", y = n, fill = Estado)) +
  geom_col(width = 1, color = "white") +
  coord_polar(theta = "y") +
  geom_text(
    aes(label = paste0(round(Porcentaje, 1), "%")),
    position = position_stack(vjust = 0.5)
  ) +
  scale_fill_manual(values = c("steelblue", "gray70")) +
  labs(
    title = "Distribución de los registros cerámicos",
    fill = "Clasificación"
  ) +
  theme_void()

print(grafica_circular)

