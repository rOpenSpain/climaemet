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


#> DÍA 30 DE NOVIEMBRE DE 2026 A LAS 11:27 HORA OFICIAL


#> PREDICCIÓN VÁLIDA PARA EL LUNES 30


#> 


#> A.- FENÓMENOS SIGNIFICATIVOS


#> Nieblas matinales con probabilidad de ser densas y extensas en


#> zonas de ambas mesetas y del interior de Galicia.


#> 


#> B.- PREDICCIÓN


#> Se prevé una jornada estable en la Península bajo la influencia


#> de las altas presiones. No obstante, a primeras horas


#> predominarán los cielos nubosos o cubiertos con nubosidad baja,


#> dejando brumas y nieblas matinales en amplias zonas, donde es


#> probable que sean densas y más extensas en regiones de ambas


#> mesetas e interior de Lugo. A lo largo del día tenderán a


#> levantar para quedar poco nuboso o con intervalos de nubes altas,


#> cubriéndose nuevamente al final en el noroeste. No se prevén


#> precipitaciones salvo en los litorales de la fachada oriental


#> donde, al igual que en Baleares, predominarán los intervalos


#> nubosos con probables chubascos ocasionales, pudiendo ser más


#> frecuentes e intensos en el entorno del cabo de la Nao. En


#> Canarias, intervalos nubosos en interiores y vertientes norte de


#> las islas de mayor relieve con probables precipitaciones


#> ocasionales y en general poco nuboso en el resto, con presencia de


#> calima ligera.


#> 


#> Las temperaturas máximas aumentarán en el Cantábrico,


#> manteniéndose en general con pocos cambios en el resto del país.


#> No obstante, la variación en la distribución de las nieblas


#> hará que también sean probables los ascensos en el entorno del


#> Tajo y de La Mancha donde se prevén menos abundantes que en


#> fechas previas. Contrariamente, dejará descensos en la meseta


#> Norte y en las depresiones del nordeste, donde se prevén más


#> abundantes. En las mínimas predominarán los descensos en la


#> mitad norte peninsular y los ascensos en Baleares y fachada


#> oriental. Heladas débiles en montañas de la mitad norte y del


#> sureste peninsular, localmente moderadas en Pirineos y pudiendo


#> afectar también al este de las mesetas.


#> 


#> Soplará moderado el alisio en Canarias, el viento del norte en


#> Baleares y litorales de la fachada oriental amainando y,


#> arreciando, el viento del sur en los de Galicia y el levante en el


#> Estrecho. Viento flojo variable en el resto, predominando la


#> componente sur en el Cantábrico y Galicia y la este en el resto,


#> con cierzo al principio en el Ebro.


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
