# Extending climaemet

**climaemet** provides functions for selected [**AEMET OpenData API**
endpoints](https://opendata.aemet.es/dist/index.html). However, the
package does not cover every endpoint.

[`get_data_aemet()`](https://ropenspain.github.io/climaemet/reference/get_data_aemet.md)
provides access to any **AEMET OpenData API** endpoint. Users must parse
endpoint-specific results themselves.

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

> AGENCIA ESTATAL DE METEOROLOGÍA PREDICCIÓN GENERAL PARA ESPAÑA DÍA 06
> DE DICIEMBRE DE 2026 A LAS 08:08 HORA OFICIAL PREDICCIÓN VÁLIDA PARA
> EL DOMINGO 6
>
> A.- FENÓMENOS SIGNIFICATIVOS Precipitaciones persistentes y que pueden
> ser fuertes en el litoral de Valencia y norte de Alicante. En la
> segunda mitad del día, son probables los chubascos fuertes en Málaga y
> en el área del Estrecho, sin descartarse en puntos del litoral de
> Murcia, sur de Alicante y entorno de las Béticas. Nieblas en ambas
> mesetas y el interior de Galicia. Descenso notable (más de 6 grados)
> de las temperaturas máximas en el interior de Valencia y la Ibérica
> sur.
>
> B.- PREDICCIÓN Se prevé que la presencia de una dana provoque un
> aumento de la inestabilidad respecto a fechas previas en el tercio
> este peninsular y en Baleares. Así, se espera predominio de cielos
> nubosos o cubiertos en la mitad este peninsular y Baleares y
> precipitaciones que se irán extendiendo de norte a sur a lo largo del
> día en todo el tercio este peninsular, Baleares, Ceuta y Melilla. En
> el litoral de Valencia y norte de Alicante podrán ser persistentes y
> fuertes y, a partir de mediodía, son probables en Málaga y en el área
> del Estrecho, sin descartarse en puntos del litoral de Murcia, sur de
> Alicante y entorno de las Béticas. En cuanto al resto de la Península,
> salvo por algunas lluvias débiles en el Cantábrico y Galicia durante
> las primeras horas, se espera una jornada estable, con abundante
> nubosidad baja matinal, brumas y nieblas en ambas mesetas y el
> interior de Galicia, y una tendencia a quedar poco nuboso. Se prevén
> nevadas débiles en montañas del norte y este, con una cota en torno a
> 1400/1600 metros en el este y 1600/1900 metros en el norte y sureste.
> En Canarias, los cielos estarán poco nubosos o con intervalos de nubes
> altas, aún con algo de calima, que tenderá a remitir.
>
> Se espera que las temperaturas máximas desciendan en la mayor parte de
> la Península, más acusadamente en la mitad este y de forma notable en
> el interior de Valencia y la Ibérica sur, y suban en las zonas de
> ambas mesetas y de las depresiones del nordeste donde las nieblas
> tengan una menor afectación que en el día previo; pocos cambios en los
> archipiélagos. Las mínimas subirán en el interior y Baleares y bajarán
> en el resto. Se prevén heladas débiles en las montañas de la mitad
> norte y sureste peninsular, la meseta norte y algunos puntos en la
> sur.
>
> Predominará el viento del este y nordeste en la mayor parte del país,
> en general flojo en el interior peninsular y moderado en los
> archipiélagos y en los litorales, con posibles intervalos fuertes en
> los de Galicia y en los de la fachada oriental.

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
