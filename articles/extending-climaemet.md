# Extending climaemet

**climaemet** provides functions for selected [**AEMET OpenData API**
endpoints](https://opendata.aemet.es/dist/index.html). However, the
package does not cover every endpoint.

Use
[`get_data_aemet()`](https://ropenspain.github.io/climaemet/reference/get_data_aemet.md)
for endpoints that return a data URL in `datos`. The function tries to
convert JSON data to a tibble. The examples below show how to work with
plain text and raw bytes.

``` r

library(climaemet)
```

## Retrieve normalized text

Some API endpoints, such as `predicciones-normalizadas-texto`, return
plain text. **climaemet** does not parse these responses, but you can
retrieve them directly:

``` r

# Endpoint: today's forecast.

today <- "/api/prediccion/nacional/hoy"

# Retrieve metadata.
knitr::kable(get_metadata_aemet(today))
```

| unidad_generadora | descripcion | periodicidad | formato | copyright | notaLegal |
|:---|:---|:---|:---|:---|:---|
| Grupo Funcional de Predicción de Referencia | Predicción general nacional para hoy / mañana / pasado mañana / medio plazo (tercer y cuarto día) / tendencia (del quinto al noveno día) | Disponibilidad. Para hoy, solo se confecciona si hay cambios significativos. Para mañana y pasado mañana diaria a las 15:00 h.o.p.. Para el medio plazo diaria a las 16:00 h.o.p.. La tendencia, diaria a las 18:30 h.o.p. | ascii/txt | © AEMET. Autorizado el uso de la información y su reproducción citando a AEMET como autora de la misma. | https://www.aemet.es/es/nota_legal |

``` r


# Retrieve data.
pred_today <- get_data_aemet(today)
#> ℹ Response MIME type: "text/plain".
#> → Returning a UTF-8 `character` string.
```

``` r

# Produce a result.

clean <- gsub("\r", "\n", pred_today, fixed = TRUE)
clean <- gsub("\n\n\n", "\n", clean, fixed = TRUE)

cat("<blockquote>", clean, "</blockquote>", sep = "\n")
```

> AGENCIA ESTATAL DE METEOROLOGÍA PREDICCIÓN GENERAL PARA ESPAÑA DÍA 27
> DE DICIEMBRE DE 2026 A LAS 08:05 HORA OFICIAL PREDICCIÓN VÁLIDA PARA
> EL DOMINGO 27
>
> A.- FENÓMENOS SIGNIFICATIVOS Rachas muy fuertes de viento (superiores
> a 70 km/h) de componente este en Canarias y de norte en el Ebro y
> aledaños, Baleares, Ampurdán y Pirineos, incluso puntualmente
> huracanadas (superiores a 120 km/h) en cumbres de Pirineos y zonas
> expuestas del Bajo Ebro. Descenso de notable a extraordinario (mayor
> de 6 grados) de las temperaturas máximas en amplias zonas de interior
> de la mitad norte peninsular. Nieblas densas durante la mañana en la
> depresión central de Lleida y en zonas de la meseta norte, donde
> podrán ser engelantes y volverán a formarse a últimas horas.
>
> B.- PREDICCIÓN Se espera que persista una situación dominada por las
> altas presiones en la mayor parte de la Península y Baleares. No
> obstante, la llegada de un frente frío y la posterior entrada de un
> flujo húmedo del norte dejarán un predominio de cielos nubosos o
> cubiertos en la mitad norte peninsular, con precipitaciones en el
> extremo norte y en la Ibérica. La cota de nieve se situará en torno a
> 1200-1400 m. Posibles chubascos en Mallorca y Menorca, menos probables
> en el nordeste de Cataluña, durante la segunda mitad del día. Cielos
> con intervalos de nubes altas en la mitad sur peninsular, y en
> Canarias cielos nubosos en vertientes norte de las islas montañosas y
> poco nuboso en el resto.
>
> Probables nieblas matinales afectando a la meseta, Baleares, Galicia,
> Alborán y depresiones del nordeste, con bancos de niebla que podrán
> ser persistentes en montañas y zonas bajas de la mitad norte.
>
> Las temperaturas máximas descenderán en la Península y Baleares, de
> forma notable a extraordinaria en amplias zonas de interior de la
> mitad norte, exceptuando zonas bajas de la meseta norte con ascensos.
> También ascensos en Melilla e islas Canarias orientales. Las mínimas
> ascenderán en el Ebro, cuadrante noroeste y de forma localmente
> notable en el Cantábrico. Pocos cambios en Canarias y predominio de
> los descensos en el resto. Se esperan heladas débiles en ambas
> mesetas, depresiones del nordeste y en montañas de la mitad norte y
> del sureste, localmente moderadas en la meseta norte.
>
> Soplará viento de componente norte en la Península y Baleares, con
> poniente en el Estrecho y Alborán. Será en general moderado en los
> litorales, Baleares y cuadrante nordeste y flojo en el resto, llegando
> a fuerte con probables rachas muy fuertes en el Ebro y zonas aledañas,
> Ampurdán, norte de Baleares y Pirineo, incluso puntualmente
> huracanadas en cumbres de Pirineos y zonas expuestas del Bajo Ebro. En
> Canarias soplará el viento de componente este con intervalos fuertes y
> alguna racha muy fuerte.

## Retrieve maps

AEMET also provides maps, usually with the `image/gif` MIME type. You
can retrieve these binary responses directly:

``` r

# Map endpoint.
a_map <- "/api/mapasygraficos/analisis"

# Retrieve metadata.
knitr::kable(get_metadata_aemet(a_map))
```

| unidad_generadora | descripción | periodicidad | formato | copyright | notaLegal |
|:---|:---|:---|:---|:---|:---|
| Grupo Funcional de Jefes de Turno | Mapas de análisis de frentes en superficie | Dos veces al día, a las 02:00 y 14:00 h.o.p. en invierno y a las 03:00 y 15:00 en verano. | image/gif | © AEMET. Autorizado el uso de la información y su reproducción citando a AEMET como autora de la misma. | https://www.aemet.es/es/nota_legal |

``` r

the_map <- get_data_aemet(a_map)
#> ℹ Response MIME type: "image/gif".
#> → Returning `raw` bytes. See also `base::writeBin()`.

# Write as GIF and include it.
giffile <- "example-gif.gif"
writeBin(the_map, giffile)

# Display in the vignette. It may be rotated.
knitr::include_graphics(giffile)
```

![Surface weather analysis map with pressure contours and weather fronts
over Europe and the North Atlantic. High- and low-pressure centers and
front symbols describe the weather systems around the Iberian Peninsula.
The analysis date and time are printed on the map. ](example-gif.gif)

Example: surface analysis map provided by AEMET
