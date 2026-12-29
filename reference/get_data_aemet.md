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

  The endpoint path relative to the AEMET OpenData base URL, starting
  with `/api/`. See <https://opendata.aemet.es/dist/index.html>.

- verbose:

  A logical value. If `TRUE`, displays information about the exchange
  between the client and server.

## Value

A [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html)
when conversion succeeds. Otherwise, the result is a
[raw](https://rdrr.io/r/base/raw.html) vector or a
[character](https://rdrr.io/r/base/character.html) string. The result is
`NULL` if the initial response lacks the requested link, the final
response has no body or the API reports a failure that the package
handles without raising an error.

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


#> DÍA 27 DE DICIEMBRE DE 2026 A LAS 08:05 HORA OFICIAL


#> PREDICCIÓN VÁLIDA PARA EL DOMINGO 27


#> 


#> A.- FENÓMENOS SIGNIFICATIVOS


#> Rachas muy fuertes de viento (superiores a 70 km/h) de componente


#> este en Canarias y de norte en el Ebro y aledaños, Baleares,


#> Ampurdán y Pirineos, incluso puntualmente huracanadas (superiores


#> a 120 km/h) en cumbres de Pirineos y zonas expuestas del Bajo


#> Ebro. Descenso de notable a extraordinario (mayor de 6 grados) de


#> las temperaturas máximas en amplias zonas de interior de la mitad


#> norte peninsular. Nieblas densas durante la mañana en la


#> depresión central de Lleida y en zonas de la meseta norte, donde


#> podrán ser engelantes y volverán a formarse a últimas horas.


#> 


#> B.- PREDICCIÓN


#> Se espera que persista una situación dominada por las altas


#> presiones en la mayor parte de la Península y Baleares. No


#> obstante, la llegada de un frente frío y la posterior entrada de


#> un flujo húmedo del norte dejarán un predominio de cielos


#> nubosos o cubiertos en la mitad norte peninsular, con


#> precipitaciones en el extremo norte y en la Ibérica. La cota de


#> nieve se situará en torno a 1200-1400 m. Posibles chubascos en


#> Mallorca y Menorca, menos probables en el nordeste de Cataluña,


#> durante la segunda mitad del día. Cielos con intervalos de nubes


#> altas en la mitad sur peninsular, y en Canarias cielos nubosos en


#> vertientes norte de las islas montañosas y poco nuboso en el


#> resto.


#> 


#> Probables nieblas matinales afectando a la meseta, Baleares,


#> Galicia, Alborán y depresiones del nordeste, con bancos de niebla


#> que podrán ser persistentes en montañas y zonas bajas de la


#> mitad norte.


#> 


#> Las temperaturas máximas descenderán en la Península y


#> Baleares, de forma notable a extraordinaria en amplias zonas de


#> interior de la mitad norte, exceptuando zonas bajas de la meseta


#> norte con ascensos. También ascensos en Melilla e islas Canarias


#> orientales. Las mínimas ascenderán en el Ebro, cuadrante


#> noroeste y de forma localmente notable en el Cantábrico. Pocos


#> cambios en Canarias y predominio de los descensos en el resto. Se


#> esperan heladas débiles en ambas mesetas, depresiones del


#> nordeste y en montañas de la mitad norte y del sureste,


#> localmente moderadas en la meseta norte.


#> 


#> Soplará viento de componente norte en la Península y Baleares,


#> con poniente en el Estrecho y Alborán. Será en general moderado


#> en los litorales, Baleares y cuadrante nordeste y flojo en el


#> resto, llegando a fuerte con probables rachas muy fuertes en el


#> Ebro y zonas aledañas, Ampurdán, norte de Baleares y Pirineo,


#> incluso puntualmente huracanadas en cumbres de Pirineos y zonas


#> expuestas del Bajo Ebro. En Canarias soplará el viento de


#> componente este con intervalos fuertes y alguna racha muy fuerte.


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
