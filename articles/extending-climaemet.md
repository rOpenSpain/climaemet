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

> AGENCIA ESTATAL DE METEOROLOGÍA PREDICCIÓN GENERAL PARA ESPAÑA DÍA 14
> DE DICIEMBRE DE 2026 A LAS 08:25 HORA OFICIAL PREDICCIÓN VÁLIDA PARA
> EL LUNES 14
>
> A.- FENÓMENOS SIGNIFICATIVOS Nieblas con probabilidad de ser densas y
> extensas en la meseta Norte, interiores de Galicia y en las
> depresiones de Extremadura y del nordeste peninsular. Probables
> chubascos fuertes con tormenta en La Palma.
>
> B.- PREDICCIÓN Se mantendrá una situación de estabilidad en la
> Península y Baleares con un predominio de cielos poco nubosos o
> despejados. No obstante, durante la primera mitad del día se darán
> cielos nubosos o cubiertos en la meseta Norte y regiones de la Sur,
> así como en interiores de Galicia, alto Ebro, Cantábrico oriental,
> Ibérica, depresiones del nordeste, Estrecho y Melilla, con brumas y
> nieblas en amplias zonas que es probable que sean densas y extensas en
> interiores de Galicia, depresiones de Extremadura y del nordeste
> peninsular y en la meseta Norte, donde podrán ser engelantes. A lo
> largo del día tenderá por lo general a levantar para quedar poco
> nuboso o despejado, si bien podrían ser localmente persistentes. No se
> esperan precipitaciones, salvo con baja probabilidad alguna lluvia
> débil y ocasional en el extremo oriental del Cantábrico y cara norte
> de los Pirineos, donde podría ser en forma de nieve por encima de
> 1800-2000 metros. Por el contrario, en Canarias se mantendrá la
> inestabilidad con cielos nubosos o cubiertos y probables chubascos y
> tormentas en las islas occidentales, con probabilidad de ser fuertes
> en La Palma y una tendencia a ir despejando; con presencia de calima
> en altura.
>
> Las temperaturas por lo general experimentarán pocos cambios, con
> predominio de los ascensos en el sureste peninsular y de los descensos
> para las mínimas en el Cantábrico oriental y alto Ebro. Se mantendrán
> las heladas débiles en regiones de ambas mesetas y, localmente
> moderadas, en entornos de montaña de la mitad norte y del sureste
> peninsular.
>
> Soplará viento moderado de componente este en Canarias y del noroeste
> en Baleares y Ampurdán, con posibilidad de algún intervalo fuerte en
> este caso. También intervalos moderados de viento del sur en litorales
> de Galicia y arreciando de levante en el Estrecho. En el resto, viento
> flojo variable, con predominio de la componente sur en Galicia y el
> Cantábrico, la norte en la mitad este peninsular y la este en el
> Guadalquivir y Alborán.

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
