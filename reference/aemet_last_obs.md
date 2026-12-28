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
#> $ fint      <dttm> 2026-12-28 08:00:00, 2026-12-28 09:00:00, 2026-12-28 10:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 12.1, 13.5, 13.8, 13.7, 15.8, 15.1, 15.1, 14.5, 15.0, 14.9, …
#> $ vv        <dbl> 7.5, 8.3, 8.3, 9.2, 9.3, 8.7, 9.6, 9.8, 9.2, 8.8, 8.4, 6.7, …
#> $ dv        <dbl> 309, 302, 310, 315, 317, 322, 324, 316, 317, 310, 301, 307, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 298, 315, 323, 313, 313, 330, 325, 318, 330, 323, 300, 318, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 997.2, 997.4, 997.8, 997.2, 997.1, 996.2, 995.7, 996.1, 996.…
#> $ hr        <dbl> 80, 78, 75, 71, 67, 61, 56, 55, 64, 64, 65, 69, 86, 87, 81, …
#> $ stdvv     <dbl> 1.4, 1.4, 1.6, 1.5, 1.7, 1.6, 1.7, 1.7, 1.7, 1.6, 1.6, 1.4, …
#> $ ts        <dbl> 10.9, 12.3, 13.6, 15.0, 16.1, 17.1, 17.3, 16.2, 14.5, 13.2, …
#> $ pres_nmar <dbl> 1027.7, 1027.8, 1028.1, 1027.4, 1027.2, 1026.1, 1025.6, 1026…
#> $ tamin     <dbl> 11.3, 11.6, 12.4, 13.3, 14.5, 15.5, 16.4, 16.5, 14.9, 13.8, …
#> $ ta        <dbl> 11.6, 12.4, 13.3, 14.5, 15.5, 16.5, 16.9, 16.5, 14.9, 13.8, …
#> $ tamax     <dbl> 11.6, 12.4, 13.3, 14.5, 15.5, 16.5, 17.0, 17.0, 16.5, 14.9, …
#> $ tpr       <dbl> 8.3, 8.7, 8.9, 9.3, 9.4, 8.9, 8.1, 7.4, 8.1, 7.1, 6.5, 6.7, …
#> $ stddv     <dbl> 11, 10, 11, 11, 9, 11, 11, 10, 10, 10, 10, 11, 21, 25, 29, 2…
#> $ inso      <dbl> 20.1, 48.8, 60.0, 60.0, 60.0, 60.0, 60.0, 60.0, 45.9, 2.2, 0…
#> $ tss5cm    <dbl> 8.6, 8.7, 9.0, 9.6, 10.2, 10.9, 11.5, 11.8, 11.6, 11.4, 11.0…
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 8.9, 8.9, 8.9, 9.0, 9.1, 9.2, 9.4, 9.6, 9.8, 10.0, 10.1, 10.…
```
