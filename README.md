# Concentración espacial de homicidios por sexo en México

## Descripción

Proyecto final de Matemáticas (MCIG, CentroGeo). Pregunta si los homicidios de hombres y de mujeres se concentran espacialmente de la misma forma. Para responderla, calcula los índices de Moran global y local (LISA) en forma matricial para cada sexo y compara los resultados, con tasas municipales por sexo de 2020 a 2024. Usa las Estadísticas de Defunciones Registradas (EDR) del INEGI por municipio de ocurrencia, la población por municipio y sexo, y el Marco Geoestadístico del INEGI. El resultado es un reporte en PDF hecho con R Markdown.

El proyecto está organizado en dos tareas, `clean` y `write`. El contexto del proyecto (requisitos, decisiones y literatura) está en `context/CLAUDE.md`.

## Directorios principales

* `clean`: limpia los datos crudos. `src/1_clean_homicides.R` se queda con las variables de interés de las EDR (municipio de ocurrencia, sexo, año y tipo de defunción), filtra los homicidios, recodifica los valores y suma los homicidios de 2020 a 2024 de hombres y de mujeres por municipio (solo aparecen los municipios con al menos un homicidio). `src/2_clean_population.R` se queda con la población por municipio y sexo del Censo 2020 (ITER), con los nombres de la entidad y del municipio.
* `write`: `src/1_final_report.Rmd` completa con ceros los municipios sin homicidios, calcula las tasas por 100 mil habitantes del mismo sexo, construye la matriz de vecindad W y calcula los índices de Moran. También presenta y discute los resultados, y se compila en `output/1_final_report.pdf`.

## Organización de los directorios

Cada tarea es una carpeta independiente con algunos o todos estos subdirectorios:

* `input/`: archivos que lee la tarea. Los datos de una tarea anterior son atajos ("symlinks") al `output/` de esa tarea; por ejemplo, `write/input/1_clean_homicides.csv` apunta a `clean/output/1_clean_homicides.csv`. Los datos crudos descargados del INEGI van en `clean/input/`, salvo la capa municipal del Marco Geoestadístico, que va en `write/input/`. Nada en `input/` se edita a mano ni con código.
* `src/`: scripts que convierten `input/` en `output/`. Se numeran en el orden en que corren (`src/1_...`, luego `src/2_...`), y cada archivo de salida empieza con el número del script que lo generó.
* `output/`: todo lo que generan los scripts. Si se borra y se vuelven a correr los scripts, se regenera por completo.
* `hand/`: archivos yaml que se editan a mano (años, nombres de variables y códigos) y que leen los scripts, para que esos valores nunca estén fijos en el código.
* `Makefile`: detecta cambios en los scripts, en `hand/` o en los insumos y vuelve a correr solo lo afectado. Se corre `make` desde la carpeta de la tarea.

### Almacenamiento de datos

Los datos crudos de `clean/input/` y de `write/input/` se guardan localmente pero no se suben a git (ver `.gitignore`). Los CSV limpios de `clean/output/` sí se suben, así que en un clon nuevo los atajos de `write/input/` funcionan y el reporte se puede compilar con solo descargar la capa municipal del Marco Geoestadístico. De `write/output/` solo se sube el PDF final.

## Reproducir / actualizar los datos

Requisitos: R (con el paquete `pacman`, que instala lo demás), LaTeX para compilar el PDF, y `make`.

Para reconstruir todo desde cero, desde `final_project/`:

1. Descargar a `clean/input/` los microdatos de las EDR de los años en `clean/hand/years.yaml` (solo los archivos `DEFUN`) y el ITER del Censo 2020 (`ITER_NALCSV20.csv`). Del Marco Geoestadístico 2020 integrado del INEGI, copiar a `write/input/` solo la capa municipal (`conjunto_de_datos/00mun.*`), que el reporte lee directamente.
2. `make clean_output` (opcional; borra todos los archivos generados).
3. `make`

Para agregar un año nuevo:

1. Agregar el año a `clean/hand/years.yaml` y descargar sus microdatos a `clean/input/`.
2. Revisar el descriptor de archivos de ese año en la documentación del INEGI: confirmar que no cambiaron los nombres ni los códigos de `ent_ocurr`, `mun_ocurr`, `sexo`, `anio_ocur` y `presunto` (tipo de defunción). Si cambiaron, editar `clean/hand/homicides_codes.yaml`.
3. Desde `final_project/`, correr `make`.

## Licencia y contacto

Este proyecto tiene licencia MIT; ver `LICENSE`.

Para dudas sobre este proyecto, contactar a Sierra Wells en sierrawells@gmail.com.
