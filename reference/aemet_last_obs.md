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
#> $ fint      <dttm> 2026-12-28 22:00:00, 2026-12-28 23:00:00, 2026-12-29 00:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 12.5, 12.3, 14.0, 12.1, 14.3, 13.1, 13.6, 14.8, 16.0, 15.4, …
#> $ vv        <dbl> 7.4, 7.9, 7.3, 8.3, 7.9, 9.1, 10.4, 11.1, 10.6, 6.9, 7.9, 7.…
#> $ dv        <dbl> 293, 290, 287, 289, 290, 298, 296, 300, 300, 298, 294, 289, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 308, 290, 300, 303, 305, 303, 295, 303, 298, 303, 290, 283, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 997.8, 997.7, 997.7, 997.3, 997.4, 997.0, 996.5, 996.3, 996.…
#> $ hr        <dbl> 76, 77, 77, 76, 77, 79, 80, 79, 78, 79, 76, 71, 66, 72, 74, …
#> $ stdvv     <dbl> 1.2, 1.3, 1.0, 1.4, 1.3, 1.5, 1.1, 1.5, 1.4, 0.9, 1.2, 0.9, …
#> $ ts        <dbl> 9.8, 9.6, 9.4, 9.8, 9.7, 9.7, 9.2, 9.2, 9.1, 8.8, 8.8, 10.7,…
#> $ pres_nmar <dbl> 1028.5, 1028.4, 1028.4, 1027.9, 1028.0, 1027.7, 1027.2, 1027…
#> $ tamin     <dbl> 10.4, 10.2, 10.1, 10.1, 10.5, 10.2, 9.9, 9.8, 9.7, 9.5, 9.3,…
#> $ ta        <dbl> 10.5, 10.3, 10.1, 10.7, 10.5, 10.3, 9.9, 9.8, 9.8, 9.5, 9.7,…
#> $ tamax     <dbl> 11.0, 10.6, 10.4, 10.7, 10.9, 10.5, 10.6, 10.0, 9.8, 9.8, 9.…
#> $ tpr       <dbl> 6.4, 6.4, 6.2, 6.7, 6.7, 6.8, 6.5, 6.4, 6.1, 6.1, 5.6, 5.6, …
#> $ stddv     <dbl> 10, 9, 8, 9, 10, 8, 6, 7, 7, 8, 7, 6, 20, 40, 70, 9, 31, 28,…
#> $ inso      <dbl> 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 14.4, 60.0…
#> $ tss5cm    <dbl> 10.0, 9.8, 9.6, 9.5, 9.4, 9.3, 9.2, 9.1, 9.0, 8.9, 8.8, 8.7,…
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 10.3, 10.2, 10.2, 10.1, 10.1, 10.0, 10.0, 9.9, 9.9, 9.8, 9.8…
```
