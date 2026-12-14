# Query the AEMET OpenData API

Retrieves data and metadata from AEMET and converts JSON responses to a
[tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html) when
possible.

## Usage

``` r
get_data_aemet(apidest, verbose = FALSE)

get_metadata_aemet(apidest, verbose = FALSE)
```

## Source

<https://opendata.aemet.es/dist/index.html>.

## Arguments

- apidest:

  A character string containing the destination URL. See
  <https://opendata.aemet.es/dist/index.html>.

- verbose:

  A logical value. If `TRUE`, displays information about the exchange
  between the client and server.

## Value

A [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html)
when possible, otherwise a [raw](https://rdrr.io/r/base/raw.html) vector
or a [character](https://rdrr.io/r/base/character.html) string as
provided by
[`httr2::resp_body_raw()`](https://httr2.r-lib.org/reference/resp_body_raw.html)
or
[`httr2::resp_body_string()`](https://httr2.r-lib.org/reference/resp_body_raw.html).

## See also

[`vignette("extending-climaemet", package = "climaemet")`](https://ropenspain.github.io/climaemet/articles/extending-climaemet.md)
provides usage examples.

AEMET OpenData API functions:
[`aemet_api_key()`](https://ropenspain.github.io/climaemet/reference/aemet_api_key.md),
[`aemet_detect_api_key()`](https://ropenspain.github.io/climaemet/reference/aemet_detect_api_key.md)

## Examples

``` r
# Run only when AEMET_API_KEY is detected.

url <- "/api/valores/climatologicos/inventarioestaciones/todasestaciones"

get_data_aemet(url)
#> # A tibble: 926 × 7
#>    latitud provincia     altitud indicativo nombre             indsinop longitud
#>    <chr>   <chr>         <chr>   <chr>      <chr>              <chr>    <chr>   
#>  1 394924N ILLES BALEARS 490     B013X      ESCORCA, LLUC      "08304"  025309E 
#>  2 394744N BALEARES      5       B051A      SÓLLER, PUERTO     "08316"  024129E 
#>  3 394121N BALEARES      60      B087X      BANYALBUFAR        ""       023046E 
#>  4 393446N BALEARES      52      B103B      ANDRATX - SANT ELM ""       022208E 
#>  5 393305N BALEARES      50      B158X      CALVIÀ, ES CAPDEL… ""       022759E 
#>  6 393315N BALEARES      3       B228       PALMA, PUERTO      "08301"  023731E 
#>  7 393832N BALEARES      95      B236C      PALMA, UNIVERSITAT ""       023838E 
#>  8 394406N ILLES BALEARS 1030    B248       SIERRA DE ALFABIA… "08303"  024247E 
#>  9 393621N BALEARES      47      B275E      SON BONET, AEROPU… "08302"  024224E 
#> 10 393339N BALEARES      5       B278       PALMA DE MALLORCA… "08306"  024412E 
#> # ℹ 916 more rows

# Metadata.

get_metadata_aemet(url)
#> # A tibble: 7 × 7
#>   unidad_generadora         periodicidad descripcion formato copyright notaLegal
#>   <chr>                     <chr>        <chr>       <chr>   <chr>     <chr>    
#> 1 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 2 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 3 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 4 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 5 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 6 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> 7 Servicio del Banco de Da… 1 vez al día Inventario… applic… © AEMET.… https://…
#> # ℹ 1 more variable: campos <df[,4]>

# Get data from any API endpoint.

# Plain text.

plain <- get_data_aemet("/api/prediccion/nacional/hoy")
#> ℹ Response MIME type: "text/plain".
#> → Returning a UTF-8 `character` string.

cat(plain)
#> AGENCIA ESTATAL DE METEOROLOGÍA


#> PREDICCIÓN GENERAL PARA ESPAÑA 


#> DÍA 14 DE DICIEMBRE DE 2026 A LAS 08:25 HORA OFICIAL


#> PREDICCIÓN VÁLIDA PARA EL LUNES 14


#> 


#> A.- FENÓMENOS SIGNIFICATIVOS


#> Nieblas con probabilidad de ser densas y extensas en la meseta


#> Norte, interiores de Galicia y en las depresiones de Extremadura y


#> del nordeste peninsular. Probables chubascos fuertes con tormenta


#> en La Palma.


#> 


#> B.- PREDICCIÓN


#> Se mantendrá una situación de estabilidad en la Península y


#> Baleares con un predominio de cielos poco nubosos o despejados. No


#> obstante, durante la primera mitad del día se darán cielos


#> nubosos o cubiertos en la meseta Norte y regiones de la Sur, así


#> como en interiores de Galicia, alto Ebro, Cantábrico oriental,


#> Ibérica, depresiones del nordeste, Estrecho y Melilla, con brumas


#> y nieblas en amplias zonas que es probable que sean densas y


#> extensas en interiores de Galicia, depresiones de Extremadura y


#> del nordeste peninsular y en la meseta Norte, donde podrán ser


#> engelantes. A lo largo del día tenderá por lo general a levantar


#> para quedar poco nuboso o despejado, si bien podrían ser


#> localmente persistentes. No se esperan precipitaciones, salvo con


#> baja probabilidad alguna lluvia débil y ocasional en el extremo


#> oriental del Cantábrico y cara norte de los Pirineos, donde


#> podría ser en forma de nieve por encima de 1800-2000 metros. Por


#> el contrario, en Canarias se mantendrá la inestabilidad con


#> cielos nubosos o cubiertos y probables chubascos y tormentas en


#> las islas occidentales, con probabilidad de ser fuertes en La


#> Palma y una tendencia a ir despejando; con presencia de calima en


#> altura.


#> 


#> Las temperaturas por lo general experimentarán pocos cambios, con


#> predominio de los ascensos en el sureste peninsular y de los


#> descensos para las mínimas en el Cantábrico oriental y alto


#> Ebro. Se mantendrán las heladas débiles en regiones de ambas


#> mesetas y, localmente moderadas, en entornos de montaña de la


#> mitad norte y del sureste peninsular.


#> 


#> Soplará viento moderado de componente este en Canarias y del


#> noroeste en Baleares y Ampurdán, con posibilidad de algún


#> intervalo fuerte en este caso. También intervalos moderados de


#> viento del sur en litorales de Galicia y arreciando de levante en


#> el Estrecho. En el resto, viento flojo variable, con predominio de


#> la componente sur en Galicia y el Cantábrico, la norte en la


#> mitad este peninsular y la este en el Guadalquivir y Alborán.


#> 



# An image.

image <- get_data_aemet("/api/mapasygraficos/analisis")
#> ℹ Response MIME type: "image/gif".
#> → Returning `raw` bytes. See also `base::writeBin()`.

# Write and read.
tmp <- tempfile(fileext = ".gif")

writeBin(image, tmp)

gganimate::gif_file(tmp)
```
