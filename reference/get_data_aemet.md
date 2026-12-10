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


#> DÍA 06 DE DICIEMBRE DE 2026 A LAS 08:08 HORA OFICIAL


#> PREDICCIÓN VÁLIDA PARA EL DOMINGO 6


#> 


#> A.- FENÓMENOS SIGNIFICATIVOS


#> Precipitaciones persistentes y que pueden ser fuertes en el


#> litoral de Valencia y norte de Alicante. En la segunda mitad del


#> día, son probables los chubascos fuertes en Málaga y en el área


#> del Estrecho, sin descartarse en puntos del litoral de Murcia, sur


#> de Alicante y entorno de las Béticas. Nieblas en ambas mesetas y


#> el interior de Galicia. Descenso notable (más de 6 grados) de las


#> temperaturas máximas en el interior de Valencia y la Ibérica


#> sur.


#> 


#> B.- PREDICCIÓN


#> Se prevé que la presencia de una dana provoque un aumento de la


#> inestabilidad respecto a fechas previas en el tercio este


#> peninsular y en Baleares. Así, se espera predominio de cielos


#> nubosos o cubiertos en la mitad este peninsular y Baleares y


#> precipitaciones que se irán extendiendo de norte a sur a lo largo


#> del día en todo el tercio este peninsular, Baleares, Ceuta y


#> Melilla. En el litoral de Valencia y norte de Alicante podrán ser


#> persistentes y fuertes y, a partir de mediodía, son probables en


#> Málaga y en el área del Estrecho, sin descartarse en puntos del


#> litoral de Murcia, sur de Alicante y entorno de las Béticas. En


#> cuanto al resto de la Península, salvo por algunas lluvias


#> débiles en el Cantábrico y Galicia durante las primeras horas,


#> se espera una jornada estable, con abundante nubosidad baja


#> matinal, brumas y nieblas en ambas mesetas y el interior de


#> Galicia, y una tendencia a quedar poco nuboso. Se prevén nevadas


#> débiles en montañas del norte y este, con una cota en torno a


#> 1400/1600 metros en el este y 1600/1900 metros en el norte y


#> sureste. En Canarias, los cielos estarán poco nubosos o con


#> intervalos de nubes altas, aún con algo de calima, que tenderá a


#> remitir.


#> 


#> Se espera que las temperaturas máximas desciendan en la mayor


#> parte de la Península, más acusadamente en la mitad este y de


#> forma notable en el interior de Valencia y la Ibérica sur, y


#> suban en las zonas de ambas mesetas y de las depresiones del


#> nordeste donde las nieblas tengan una menor afectación que en el


#> día previo; pocos cambios en los archipiélagos. Las mínimas


#> subirán en el interior y Baleares y bajarán en el resto. Se


#> prevén heladas débiles en las montañas de la mitad norte y


#> sureste peninsular, la meseta norte y algunos puntos en la sur.


#> 


#> Predominará el viento del este y nordeste en la mayor parte del


#> país, en general flojo en el interior peninsular y moderado en


#> los archipiélagos y en los litorales, con posibles intervalos


#> fuertes en los de Galicia y en los de la fachada oriental.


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
