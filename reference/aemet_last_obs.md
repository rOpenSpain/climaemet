# Latest observations from weather stations

Retrieves the latest observations for one or more weather stations.

## Usage

``` r
aemet_last_obs(
  station = "all",
  verbose = FALSE,
  return_sf = FALSE,
  extract_metadata = FALSE,
  progress = TRUE
)
```

## Arguments

- station:

  A character vector of station identifiers (see
  [`aemet_stations()`](https://ropenspain.github.io/climaemet/reference/aemet_stations.md))
  or `"all"` for all stations.

- verbose:

  A logical value. If `TRUE`, displays information about the exchange
  between the client and server.

- return_sf:

  A logical value. If `TRUE`, attempts to convert the result to an
  [`sf`](https://r-spatial.github.io/sf/reference/sf.html) object.
  Returns a
  [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html) if
  [sf](https://CRAN.R-project.org/package=sf) is unavailable or
  coordinates are missing.

- extract_metadata:

  A logical value. If `TRUE`, returns a
  [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html)
  describing the response fields. See
  [`get_metadata_aemet()`](https://ropenspain.github.io/climaemet/reference/get_data_aemet.md).

- progress:

  A logical value. If `TRUE`, displays a progress bar in a dynamic
  terminal when `verbose = FALSE`.

## Value

A [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html) or
an [`sf`](https://r-spatial.github.io/sf/reference/sf.html) object.

## API key

Queries to the AEMET OpenData API require an API key. Use
[`aemet_api_key()`](https://ropenspain.github.io/climaemet/reference/aemet_api_key.md)
to set it globally. Query timeout can be controlled with
`options(climaemet_timeout = 60)` (default value). See
[`httr2::req_timeout()`](https://httr2.r-lib.org/reference/req_timeout.html)
for details.

## See also

[`aemet_stations()`](https://ropenspain.github.io/climaemet/reference/aemet_stations.md)
for station identifiers.

Weather observations:
[`aemet_alerts()`](https://ropenspain.github.io/climaemet/reference/aemet_alerts.md)

## Examples

``` r
obs <- aemet_last_obs(c("9434", "3195"))
dplyr::glimpse(obs)
#> Rows: 24
#> Columns: 25
#> $ idema     <chr> "9434", "9434", "9434", "9434", "9434", "9434", "9434", "943…
#> $ lon       <dbl> -1.004167, -1.004167, -1.004167, -1.004167, -1.004167, -1.00…
#> $ fint      <dttm> 2026-12-29 22:00:00, 2026-12-29 23:00:00, 2026-12-30 00:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 2.2, 1.3, 1.6, 1.9, 1.6, 1.5, 1.4, 0.9, 1.3, 1.6, 1.3, 2.1, …
#> $ vv        <dbl> 1.3, 0.5, 0.6, 1.5, 0.8, 0.3, 0.8, 0.4, 0.7, 0.8, 1.0, 1.1, …
#> $ dv        <dbl> 139, 82, 289, 228, 32, 213, 234, 223, 111, 34, 87, 62, 318, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 225, 165, 83, 233, 235, 90, 270, 160, 160, 70, 88, 60, 308, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 994.3, 994.2, 993.9, 993.4, 993.1, 992.7, 991.9, 991.6, 991.…
#> $ hr        <dbl> 91, 88, 91, 92, 94, 94, 96, 94, 97, 97, 98, 98, 77, 77, 79, …
#> $ stdvv     <dbl> 0.2, 0.1, 0.0, 0.2, 0.1, 0.3, 0.1, 0.2, 0.1, 0.2, 0.1, 0.2, …
#> $ ts        <dbl> 4.5, 3.2, 3.1, 3.0, 2.0, 1.2, 2.1, 1.6, 1.0, 1.8, 3.3, 4.5, …
#> $ pres_nmar <dbl> 1025.2, 1025.2, 1025.0, 1024.6, 1024.3, 1024.0, 1023.2, 1022…
#> $ tamin     <dbl> 6.4, 5.5, 4.9, 4.2, 3.6, 3.1, 2.6, 2.6, 2.5, 2.2, 2.2, 2.8, …
#> $ ta        <dbl> 6.5, 5.5, 4.9, 4.2, 3.6, 3.1, 2.7, 2.6, 2.8, 2.2, 2.8, 3.8, …
#> $ tamax     <dbl> 7.4, 6.5, 5.5, 5.0, 4.2, 3.6, 3.2, 2.8, 2.8, 2.8, 2.8, 3.8, …
#> $ tpr       <dbl> 5.1, 3.6, 3.6, 3.0, 2.7, 2.3, 2.1, 1.7, 2.3, 1.7, 2.5, 3.6, …
#> $ stddv     <dbl> 7, 16, 15, 7, 14, 66, 13, 20, 17, 17, 15, 15, 9, 9, 16, 13, …
#> $ inso      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss5cm    <dbl> 9.0, 8.6, 8.2, 7.9, 7.6, 7.3, 7.0, 6.8, 6.5, 6.3, 6.3, 6.4, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 10.3, 10.2, 10.0, 9.9, 9.7, 9.6, 9.4, 9.2, 9.1, 8.9, 8.7, 8.…
```
