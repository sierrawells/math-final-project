#
# Author: SW
# Maintainer(s): SW
# License: MIT License, Sierra Wells 2026
# ---------------------------------------------
# Metodología: dataton-dc-2024, import/src/2_importar_homics.R y
# clean/src/1_clean_homics.R

# Packages
if (!require(pacman)) install.packages("pacman")
pacman::p_load(tidyverse, here, yaml, janitor, foreign)

# Files
paths <- list(
  years = here("clean/hand/years.yaml"),
  codes = here("clean/hand/homicides_codes.yaml"),
  new_municipalities = here("clean/hand/new_municipalities.yaml"),
  input = here("clean/input/"),
  output = here("clean/output/1_clean_homicides.csv"))

years <- read_yaml(paths$years)
codes <- read_yaml(paths$codes)
new_municipalities <- unlist(read_yaml(paths$new_municipalities))

# Read data ====
# Un archivo DEFUN por año de registro (defun20.dbf, ..., DEFUN24.dbf); el
# INEGI cambia mayúsculas y minúsculas entre años
files <- list.files(paths$input, pattern = "^defun\\d{2}\\.dbf$",
                    ignore.case = TRUE, full.names = TRUE)

names(files) <- paste0("20", str_extract(basename(files), "\\d{2}"))

stopifnot(setequal(names(files), as.character(years)))

# Por año: seleccionar variables y quedarse solo con homicidios, antes de
# juntar los años (como en el Datatón)
homicides_raw <- files %>%
  map(~ read.dbf(.x, as.is = TRUE) %>%
        clean_names() %>%
        # presunto solo existe en 2020-2021; desde 2022 se llama tipo_defun
        rename(any_of(unlist(codes$rename))) %>%
        select(all_of(codes$keep)) %>%
        filter(as.numeric(tipo_defun) == codes$homicide_code)) %>%
  bind_rows()

# Recode ====
homicides_recoded <- homicides_raw %>%
  mutate(
    ent_ocurr = ifelse(as.numeric(ent_ocurr) == codes$na_codes$ent_ocurr,
                       NA, ent_ocurr),
    mun_ocurr = ifelse(as.numeric(mun_ocurr) == codes$na_codes$mun_ocurr,
                       NA, mun_ocurr),
    anio_ocur = ifelse(anio_ocur == codes$na_codes$anio_ocur, NA, anio_ocur),
    # Cualquier código distinto de 1 y 2 pasa a NA
    sexo = unname(unlist(codes$sex)[as.character(sexo)]))

# Filter ====
# Quitar las defunciones ocurridas fuera de México
homicides_mexico <- homicides_recoded %>%
  filter(!as.numeric(ent_ocurr) %in% codes$abroad_codes)

# Quedarse con los homicidios ocurridos en el periodo (no importa el año de
# registro)
homicides_period <- homicides_mexico %>%
  filter(anio_ocur %in% years)

# Sin municipio o sin sexo no entran en ninguna tasa
homicides_clean <- homicides_period %>%
  filter(!is.na(ent_ocurr), !is.na(mun_ocurr), !is.na(sexo)) %>%
  mutate(cve_mun = paste0(str_pad(ent_ocurr, 2, pad = "0"),
                          str_pad(mun_ocurr, 3, pad = "0")),
         # Municipios creados después de 2020 pasan al municipio de 2020 del
         # que se separaron
         cve_mun = coalesce(unname(new_municipalities[cve_mun]), cve_mun)) %>%
  select(cve_mun, sexo, anio_ocur, tipo_defun)

# Check ====
# Homicidios que quedan después de cada filtro
tibble(
  step = c("Homicidios registrados en el periodo",
           "Ocurridos en México",
           "Ocurridos en el periodo",
           "Con municipio y sexo"),
  n = c(nrow(homicides_raw), nrow(homicides_mexico), nrow(homicides_period),
        nrow(homicides_clean))) %>%
  print()

homicides_clean %>%
  count(anio_ocur, sexo) %>%
  pivot_wider(names_from = sexo, values_from = n) %>%
  print()

stopifnot(
  all(homicides_clean$tipo_defun == codes$homicide_code),
  all(str_detect(homicides_clean$cve_mun, "^\\d{5}$")),
  !any(homicides_clean$cve_mun %in% names(new_municipalities)),
  all(homicides_clean$sexo %in% unlist(codes$sex)))

# Aggregate ====
# Total de homicidios 2020-2024 por municipio de ocurrencia y sexo; solo
# aparecen los municipios con al menos un homicidio
homicides_mun <- homicides_clean %>%
  count(cve_mun, sexo) %>%
  pivot_wider(names_from = sexo, values_from = n, values_fill = 0) %>%
  select(cve_mun,
         homicides_men = all_of(codes$sex[["1"]]),
         homicides_women = all_of(codes$sex[["2"]]))

# Un renglón por municipio y ningún homicidio perdido al agregar
stopifnot(
  n_distinct(homicides_mun$cve_mun) == nrow(homicides_mun),
  sum(homicides_mun$homicides_men, homicides_mun$homicides_women) ==
    nrow(homicides_clean))

# Write ====
write_csv(homicides_mun, paths$output)

# done.
