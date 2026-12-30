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
#> Rows: 26
#> Columns: 25
#> $ idema     <chr> "9434", "9434", "9434", "9434", "9434", "9434", "9434", "943…
#> $ lon       <dbl> -1.004167, -1.004167, -1.004167, -1.004167, -1.004167, -1.00…
#> $ fint      <dttm> 2026-12-30 06:00:00, 2026-12-30 07:00:00, 2026-12-30 08:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 1.3, 1.6, 1.3, 2.1, 3.2, 2.9, 3.0, 2.8, 3.8, 3.2, 2.8, 5.4, …
#> $ vv        <dbl> 0.7, 0.8, 1.0, 1.1, 2.2, 1.6, 1.9, 1.7, 1.7, 1.8, 1.2, 1.5, …
#> $ dv        <dbl> 111, 34, 87, 62, 94, 47, 95, 123, 92, 116, 24, 306, 281, 76,…
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 160, 70, 88, 60, 90, 58, 78, 90, 123, 88, 93, 258, 258, 78, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 991.5, 991.5, 991.3, 991.3, 991.2, 990.6, 989.5, 988.4, 987.…
#> $ hr        <dbl> 97, 97, 98, 98, 99, 97, 98, 95, 94, 93, 94, 94, 96, 84, 84, …
#> $ stdvv     <dbl> 0.1, 0.2, 0.1, 0.2, 0.4, 0.5, 0.4, 0.3, 0.6, 0.3, 0.3, 0.4, …
#> $ ts        <dbl> 1.0, 1.8, 3.3, 4.5, 5.3, 5.9, 5.8, 6.5, 7.1, 7.0, 6.8, 6.4, …
#> $ pres_nmar <dbl> 1022.8, 1022.8, 1022.6, 1022.4, 1022.2, 1021.6, 1020.4, 1019…
#> $ tamin     <dbl> 2.5, 2.2, 2.2, 2.8, 3.8, 4.6, 4.8, 4.9, 5.6, 6.1, 6.4, 6.1, …
#> $ ta        <dbl> 2.8, 2.2, 2.8, 3.8, 4.6, 4.9, 4.9, 5.6, 6.1, 6.5, 6.4, 6.1, …
#> $ tamax     <dbl> 2.8, 2.8, 2.8, 3.8, 4.6, 4.9, 5.0, 5.6, 6.1, 6.5, 6.6, 6.4, …
#> $ tpr       <dbl> 2.3, 1.7, 2.5, 3.6, 4.5, 4.5, 4.6, 4.8, 5.1, 5.5, 5.5, 5.1, …
#> $ stddv     <dbl> 17, 17, 15, 15, 12, 23, 16, 31, 16, 19, 24, 34, 9, 10, 8, 8,…
#> $ inso      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss5cm    <dbl> 6.5, 6.3, 6.3, 6.4, 6.7, 7.1, 7.4, 7.6, 7.9, 8.1, 8.2, 8.1, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss20cm   <dbl> 9.1, 8.9, 8.7, 8.6, 8.4, 8.4, 8.3, 8.3, 8.4, 8.4, 8.5, 8.6, …
```
