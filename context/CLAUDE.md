# Proyecto final de Matemáticas: concentración espacial de homicidios por sexo (CentroGeo)

## Contexto
- **Alumna:** Sierra Wells, Maestría en Ciencias de Información Geoespacial, CentroGeo
- **Curso:** Matemáticas (álgebra lineal, cálculo vectorial, grafos, optimización, Fourier)
- **Fechas:** descripción entregada el 3 nov 2026; **proyecto final el 17 nov 2026**
- **Idioma:** todo el texto entregable va en **español**
- **Documento de descripción (Google Doc):** `descripcion_proyecto_final_mate`, https://docs.google.com/document/d/1mK2vTPlsyDBNo-dhzd6m927rMYJw3IvuwvHzVapq-4A
- **Formato:** Times New Roman 12 pt, referencias APA 7 con sangría francesa, citas en el texto en español ("Data Cívica y el CIDE (2019)")
- **Relacionado:** el proyecto final de la clase de programación usa un modelo de homicidios con rezago espacial y error espacial (SAR/SEM) con predictores socioeconómicos. Se pueden compartir datos y la matriz W entre ambos proyectos.

## Requisitos del curso
El proyecto debe destacar al menos **1 concepto rojo**, **1 azul** y **3 de los demás**:
1. 🔴 Representación con vectores, matrices o modelos gráficos
2. 🔵 Suma, resta y productos de vectores o matrices
3. Sistemas y modelos lineales
4. Métodos de solución de sistemas lineales
5. Inversa o transpuesta
6. Transformaciones lineales, rango, (in)dependencia lineal, determinante
7. Eigenvectores y eigenvalores (**no se vieron en clase: evitarlos**)
8. Ruta, ciclo, vecindades, grado de un grafo
9. Convolución
10. Series y transformada de Fourier

Elementos que pide la descripción: título, nombre, programa, institución y fecha; introducción con motivación, justificación (cómo se ha abordado antes, con un artículo), definición del problema y propuesta de solución. **Máximo 2 páginas.**

## Diseño actual (lo que dice la descripción entregada)
**Pregunta:** ¿se concentran espacialmente de la misma forma los homicidios de hombres y de mujeres? ¿Se agrupan los asesinatos de mujeres en municipios vecinos como la violencia homicida en general? ¿Son los mismos *clusters* para ambos sexos?

**Datos**
- Homicidios: INEGI, Estadísticas de Defunciones Registradas (EDR), por **municipio de ocurrencia y sexo de la víctima**, **2020–2024 agregados** (las tasas de mujeres son inestables por los pocos casos)
- Tasas: por cada 100 mil habitantes **del mismo sexo**. Falta definir la fuente de población: Censo 2020 o proyecciones de CONAPO.
- Geometría: Marco Geoestadístico del INEGI (polígonos municipales)

**Método: índices de Moran en forma matricial**
- y = vector de tasas; z = y estandarizado (menos la media, entre la desviación estándar)
- W = matriz de vecindad: contigüidad (municipios que comparten frontera), **normalizada por filas**; Wz = promedio de los vecinos (rezago espacial)
- **Moran global:** I = zᵀWz / n, que es la pendiente de mínimos cuadrados de Wz contra z: β = (zᵀz)⁻¹zᵀWz
- **Moran local (LISA):** Iᵢ = zᵢ(Wz)ᵢ, que identifica *clusters* alto-alto, bajo-bajo y valores atípicos
- **Moran bivariado (descartado el 13 nov, ver decisión 6):** I_HM = z_Hᵀ W z_M / n (H = hombres, M = mujeres): ¿son altas las tasas de mujeres alrededor de municipios con tasas altas de hombres?

**Correspondencia con los conceptos del curso**
| Concepto | Dónde aparece |
|---|---|
| 🔴 #1 | vectores z, matriz W, grafo de vecindad |
| 🔵 #2 | centrado y − ȳ·1, producto Wz, producto punto zᵀ(Wz), escalares |
| #3 y #4 | diagrama de dispersión de Moran: recta de mínimos cuadrados, ecuaciones normales |
| #5 | zᵀ y (zᵀz)⁻¹ |
| #6 | W como transformación lineal z → Wz |
| #8 | vecindades y grado de cada municipio |

## Literatura (referencias que se usan actualmente)
- **Data Cívica y CIDE (2019).** *Claves para entender y prevenir los asesinatos de mujeres en México.* https://media.datacivica.org/pdf/claves-para-entender-y-prevenir-los-asesinatos-de-mujeres-en-mexico.pdf
  - Los homicidios de hombres y de mujeres subieron en paralelo desde 2007, en el contexto de la "guerra contra el narcotráfico".
  - El aumento para ambos sexos se debe sobre todo a homicidios en la vía pública y con arma de fuego; los asesinatos de mujeres en el hogar se mantuvieron constantes.
  - A nivel municipal, los homicidios de hombres "explicaban" el 11% de los de mujeres en 2000–2007 y el 33% en 2008–2017 (el informe no precisa el estadístico).
  - En 2017, 44 municipios concentraron el 50% de los homicidios de hombres y 54 municipios el 50% de los de mujeres.
  - **Vacío:** mapean por sexo pero comparan a simple vista; no calculan autocorrelación espacial ni identifican *clusters*. El año 2019 se infiere del texto ("mayo 2019"); no aparece en la portada.
- **Osorio (2015).** *Journal of Conflict Resolution, 59*(8), 1403–1432. https://doi.org/10.1177/0022002715587048
  - Violencia entre organizaciones criminales, 2,456 municipios, 2000–2010, datos semanales de eventos (OCVED, codificados de notas de prensa).
  - Moran global: el agrupamiento crece en el tiempo. Moran local: *clusters*.
  - También estimó un panel con rezago y error espacial (SARAR, efectos aleatorios). Su rezago espacial es **contemporáneo** (misma semana). Esa parte se dejó fuera de la descripción.
  - **Vacío:** no distingue a las víctimas por sexo; termina en 2010.
- **INEGI (2025).** *Estadísticas de Defunciones Registradas (EDR)* [Conjunto de datos]. https://www.inegi.org.mx/programas/edr/ (los datos definitivos de 2024 se publicaron el 10 nov 2025, comunicado 142/25)

**Fuentes que se usaron antes y se quitaron (por si vuelven a servir)**
- Ingram (2014), manuscrito inédito: modelo de Durbin espacial con homicidios del INEGI de 2010; compara OLS, SEM, SAR y SDM con AIC y pruebas LM; ρ ≈ 0.078. Útil para el proyecto de programación. El PDF dice "do not cite without permission".
- ACLED Conflict Index, julio 2024: México en 4.º lugar mundial, solo detrás de Palestina, Myanmar y Siria.
- INEGI: tasa de 22 por 100 mil en 2012 (comunicado 418/23) y de 21.4 en 2025, con 27,989 homicidios (comunicado 42/26).
- México Evalúa vía Agencia Reforma (2026): reportes de desaparición de 4,114 (2015) a 12,872 (2025); la desaparición oculta asesinatos, por lo que los homicidios podrían estar subestimados.
- Cadena y Garrocho (2019), "Geografía del terror": Moran y LISA para homicidios y desapariciones forzadas, 2006–2017.

## Decisiones clave (y por qué)
1. **De un modelo con rezago temporal a Moran por sexo.** La idea pasó por tres etapas: un modelo de difusión rezagada yₜ = ρWyₜ₋ₖ + Xβ + ε; luego un modelo SAR y = ρWy + Xβ + ε; y finalmente índices de Moran global, local y bivariado por sexo. Moran encaja mejor con el enfoque comparativo por sexo, cubre los conceptos requeridos y es más corto de describir.
2. **Escala nacional, no solo el Estado de México.** El álgebra matricial funciona igual a nivel nacional en R base. Construir W requiere un paquete (`spdep`), lo que cuenta como preparación de datos.
3. **Evitar eigenvalores y "máxima verosimilitud"**, porque no se vieron en clase.
4. **Datos de 2020–2024 agregados**, para estabilizar las tasas de mujeres.
5. **Justificación centrada en Osorio** (solo la parte de Moran) y en el vacío de Data Cívica y CIDE (sin medida de agrupamiento espacial).
6. **Sin índice bivariado (13 nov).** Solo Moran global y local para hombres y para mujeres por separado; después se comparan los resultados en la sección 5 del reporte.

## Pendientes para el proyecto final (17 nov)
- [ ] Descargar los microdatos de EDR 2020–2024; filtrar homicidios; agregar por municipio de ocurrencia y sexo
- [ ] Conseguir la población por municipio y sexo (Censo 2020 o CONAPO) y calcular tasas por 100 mil del mismo sexo
- [ ] Unir con el Marco Geoestadístico; revisar cambios de municipios después de 2020 y municipios sin vecinos (islas)
- [ ] Construir W (queen, normalizada por filas); reportar el grado de los municipios (concepto #8)
- [ ] Calcular I global e Iᵢ local para hombres y para mujeres (sin inferencia por permutaciones: fuera del alcance, 13 nov)
- [ ] Diagrama de dispersión de Moran con la recta de mínimos cuadrados (pendiente = I) para mostrar #3 y #4
- [ ] Mapas LISA de *clusters* para cada sexo y comparación de los *clusters*
- [ ] Comparar con los resultados de Moran de Osorio (2000–2010)
- [ ] Opcional: fecha del encabezado como "3 de noviembre de 2026"

## Riesgos y notas metodológicas
- Muchos municipios tienen 0 homicidios de mujeres: tasas inestables. Por eso el periodo agregado. El suavizado bayesiano empírico quedó fuera del alcance (decisión del 12 nov 2026).
- Diferencia de convención: `scale()` en R usa n−1. Usar I = zᵀWz / zᵀz para que no dependa de esa convención.
- Los homicidios registrados podrían subestimar la violencia letal por las desapariciones (México Evalúa, 2026).
- Moran describe agrupamiento; no controla por covariables (a diferencia de SAR).

## Patrones de código (R; preferencia: mínimo y directo, base R + dplyr/ggplot2)
Borrador **no probado**:
```r
library(sf); library(spdep); library(dplyr); library(ggplot2)

mun <- st_read("municipios.shp")             # Marco Geoestadístico INEGI, ya unido con tasas
nb  <- poly2nb(mun, queen = TRUE)
W   <- nb2mat(nb, style = "W", zero.policy = TRUE)   # normalizada por filas
grado <- card(nb)                            # grado de cada municipio (concepto #8)

z  <- as.numeric(scale(mun$tasa_mujeres))    # estandarizado
Wz <- as.numeric(W %*% z)                    # rezago espacial

I_global <- sum(z * Wz) / sum(z * z)         # zᵀWz / zᵀz
beta     <- solve(t(z) %*% z, t(z) %*% Wz)   # pendiente de mínimos cuadrados = I
I_local  <- z * Wz                           # Iᵢ = zᵢ (Wz)ᵢ

zH <- as.numeric(scale(mun$tasa_hombres))

# Validación e inferencia
lw <- nb2listw(nb, style = "W", zero.policy = TRUE)
moran.mc(mun$tasa_mujeres, lw, nsim = 999, zero.policy = TRUE)
# localmoran_perm(mun$tasa_mujeres, lw, nsim = 999, zero.policy = TRUE)

ggplot(data.frame(z, Wz), aes(z, Wz)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(x = "z", y = "Wz", title = "Diagrama de dispersión de Moran")
```

### Estilo de entregables anteriores (corrección del examen)
R Markdown en español con `output: pdf_document`; funciones auxiliares pequeñas (`norma`, `punto`); gráficas con ggplot2 (`geom_segment` + `arrow()`, `coord_fixed()`); tablas con `knitr::kable`; líneas de "Comprobación numérica" que verifican que los números coinciden con las gráficas.
