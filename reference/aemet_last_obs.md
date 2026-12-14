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

  A logical value. If `TRUE`, the function returns an
  [`sf`](https://r-spatial.github.io/sf/reference/sf.html) spatial
  object. If `FALSE` (the default), it returns a
  [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html).
  [sf](https://CRAN.R-project.org/package=sf) must be installed.

- extract_metadata:

  A logical value. If `TRUE`, returns a
  [tibble](https://tibble.tidyverse.org/reference/tbl_df-class.html)
  describing the response fields. See
  [`get_metadata_aemet()`](https://ropenspain.github.io/climaemet/reference/get_data_aemet.md).

- progress:

  A logical value. If `TRUE`, displays a
  [`cli::cli_progress_bar()`](https://cli.r-lib.org/reference/cli_progress_bar.html)
  unless `verbose = TRUE`.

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
#> $ fint      <dttm> 2026-12-14 02:00:00, 2026-12-14 03:00:00, 2026-12-14 04:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 10.6, 8.6, 6.2, 5.4, 7.5, 8.8, 6.9, 6.9, 4.9, 4.6, 6.2, 7.9,…
#> $ vv        <dbl> 5.6, 3.2, 1.6, 4.2, 5.9, 2.0, 3.8, 3.6, 2.6, 3.5, 3.9, 4.6, …
#> $ dv        <dbl> 293, 344, 347, 296, 303, 312, 319, 322, 323, 325, 313, 306, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 275, 285, 335, 288, 298, 303, 300, 308, 313, 335, 298, 320, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 997.3, 997.5, 997.8, 997.6, 997.4, 997.5, 998.3, 999.2, 999.…
#> $ hr        <dbl> 73, 79, 81, 86, 79, 79, 80, 78, 71, 64, 60, 56, 91, 88, 90, …
#> $ stdvv     <dbl> 0.9, 0.7, 0.4, 0.5, 0.6, 0.8, 1.0, 0.5, 0.4, 0.4, 0.7, 0.7, …
#> $ ts        <dbl> 9.6, 7.5, 6.1, 5.6, 7.3, 5.8, 6.3, 8.6, 12.1, 14.3, 15.5, 16…
#> $ pres_nmar <dbl> 1027.9, 1028.3, 1028.7, 1028.6, 1028.2, 1028.5, 1029.3, 1030…
#> $ tamin     <dbl> 10.5, 8.1, 7.4, 6.1, 6.9, 7.1, 5.5, 6.9, 7.7, 9.9, 11.9, 12.…
#> $ ta        <dbl> 10.6, 8.1, 7.4, 6.9, 8.4, 7.1, 6.9, 7.7, 9.9, 11.9, 12.9, 14…
#> $ tamax     <dbl> 10.9, 10.6, 9.3, 7.4, 8.5, 8.8, 7.2, 7.8, 9.9, 11.9, 12.9, 1…
#> $ tpr       <dbl> 5.9, 4.6, 4.3, 4.6, 5.0, 3.8, 3.8, 4.1, 4.8, 5.3, 5.3, 5.6, …
#> $ stddv     <dbl> 11, 15, 24, 5, 8, 51, 17, 9, 10, 13, 12, 12, 12, 17, 19, 47,…
#> $ inso      <dbl> 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 26.9, 60.0, 60.0, 60.0, 60.0, …
#> $ tss5cm    <dbl> 9.4, 9.3, 9.0, 8.7, 8.5, 8.4, 8.2, 8.1, 8.4, 9.2, 10.2, 11.0…
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 10.4, 10.3, 10.3, 10.2, 10.1, 10.1, 10.0, 9.9, 9.8, 9.7, 9.7…
```
