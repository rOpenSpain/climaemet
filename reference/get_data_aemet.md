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
#> # A tibble: 927 × 7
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
#> # ℹ 917 more rows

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
#> # ℹ 1 more variable: campos <list>

# Get data from any API endpoint.

# Plain text.

plain <- get_data_aemet("/api/prediccion/nacional/hoy")
#> ℹ Response MIME type: "text/plain".
#> → Returning a UTF-8 `character` string.

cat(plain)
#> AGENCIA ESTATAL DE METEOROLOGÍA


#> PREDICCIÓN GENERAL PARA ESPAÑA 


#> DÍA 23 DE DICIEMBRE DE 2026 A LAS 09:14 HORA OFICIAL


#> PREDICCIÓN VÁLIDA PARA EL MIÉRCOLES 23


#> 


#> A.- FENÓMENOS SIGNIFICATIVOS


#> Rachas de viento muy fuertes en Baleares, el Ampurdán, los


#> Pirineos, el entorno del bajo Ebro y otros puntos de la fachada


#> oriental. Heladas moderadas e incluso localmente fuertes en los


#> Pirineos (mínimas por debajo de los -10 grados). Nieblas densas y


#> persistentes al final del día en el interior de Galicia, meseta


#> norte y depresiones del nordeste.


#> 


#> B.- PREDICCIÓN


#> Durante este día, se espera una tendencia a la estabilización


#> con la entrada de altas presiones desde el oeste. No obstante, en


#> la mitad norte peninsular predominarán cielos nubosos o


#> cubiertos, con precipitaciones de madrugada en el área


#> cantábrica, el alto Ebro y el norte del sistema Ibérico, que


#> tenderán a cesar; nevará a partir de 800-1100 m. En la mitad sur


#> y el nordeste peninsular predominarán los cielos poco nubosos o


#> despejados. En Baleares, cielos nubosos o cubiertos con


#> precipitaciones de madrugada, probablemente con granizo y cota en


#> torno a 1000 m, tendiendo a despejar. En Canarias, cielos nubosos


#> y probables lluvias débiles y aisladas al norte de las islas de


#> mayor relieve, y poco nubosos en el resto.


#> 


#> Habrá brumas y bancos de niebla matinales en montañas de la


#> mitad norte. Nieblas densas y persistentes al final del día en el


#> interior de Galicia, meseta norte y depresiones del nordeste.


#> 


#> Las temperaturas máximas subirán en gran parte de la mitad norte


#> y en Canarias, bajarán en el Guadalquivir y litorales del


#> sureste, y variarán poco en el resto. Las mínimas bajarán en


#> general, salvo ascensos en el Cantábrico oriental y pocos cambios


#> en Canarias y el entorno de la Ibérica. Heladas débiles en


#> montañas y áreas de las depresiones del nordeste, moderadas y


#> localmente fuertes en los Pirineos.


#> 


#> Viento de componente norte en la Península y Baleares, moderado


#> en litorales, tercio oriental y archipiélago, y flojo en el


#> resto; será fuerte con rachas muy fuertes en Baleares, el


#> Ampurdán, los Pirineos, el entorno del bajo Ebro y otros puntos


#> de la fachada oriental. Rolará a componente este en el oeste y


#> sur peninsular. En Canarias, alisio con intervalos fuertes y


#> probables rachas muy fuertes en áreas expuestas.


#> 



# An image.

image <- get_data_aemet("/api/mapasygraficos/analisis")
#> ℹ Response MIME type: "application/json".
#> → Returning a UTF-8 `character` string.

# Write and read.
tmp <- tempfile(fileext = ".gif")

writeBin(image, tmp)

gganimate::gif_file(tmp)
```
