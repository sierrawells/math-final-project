#
# Author: SW
# Maintainer(s): SW
# License: MIT License, Sierra Wells 2026
# ---------------------------------------------
# Población por municipio y sexo del Censo de Población y Vivienda 2020
# (INEGI, Principales resultados por localidad, ITER), con los nombres de la
# entidad y del municipio

# Packages
if (!require(pacman)) install.packages("pacman")
pacman::p_load(tidyverse, here, janitor)

# Files
paths <- list(
  input = here("clean/input/ITER_NALCSV20.csv"),
  output = here("clean/output/2_clean_population.csv"))

# Read data ====
# Todo como texto para no perder los ceros a la izquierda de las claves
iter <- read_csv(paths$input,
                 col_types = cols(.default = "c"),
                 col_select = c(ENTIDAD, NOM_ENT, MUN, NOM_MUN, LOC, POBTOT,
                                POBFEM, POBMAS)) %>%
  clean_names()

# Clean ====
# Totales por municipio: mun 000 es el total de la entidad (o el nacional) y
# loc 0000 es el total del municipio
population <- iter %>%
  filter(mun != "000", loc == "0000") %>%
  mutate(cve_mun = paste0(entidad, mun),
         across(c(pobfem, pobmas, pobtot), as.numeric)) %>%
  select(cve_mun,
         nom_ent,
         nom_mun,
         pop_women = pobfem,
         pop_men = pobmas,
         pop_total = pobtot)

# Check ====
# Un renglón por municipio de México en 2020 (2,469) y sin valores faltantes
stopifnot(
  nrow(population) == 2469,
  n_distinct(population$cve_mun) == nrow(population),
  all(str_detect(population$cve_mun, "^\\d{5}$")),
  !anyNA(population))

# Write ====
write_csv(population, paths$output)

# done.
