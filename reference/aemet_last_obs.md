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
#> Rows: 26
#> Columns: 25
#> $ idema     <chr> "9434", "9434", "9434", "9434", "9434", "9434", "9434", "943…
#> $ lon       <dbl> -1.004167, -1.004167, -1.004167, -1.004167, -1.004167, -1.00…
#> $ fint      <dttm> 2026-12-27 06:00:00, 2026-12-27 07:00:00, 2026-12-27 08:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 5.7, 5.4, 6.3, 6.0, 11.5, 13.3, 13.7, 17.1, 18.3, 15.8, 16.7…
#> $ vv        <dbl> 3.3, 2.6, 2.2, 3.2, 6.7, 9.7, 7.9, 10.9, 10.4, 10.6, 10.4, 1…
#> $ dv        <dbl> 304, 325, 296, 288, 303, 300, 313, 301, 306, 318, 318, 315, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 323, 278, 305, 293, 300, 308, 300, 300, 293, 320, 308, 305, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 999.2, 999.8, 1000.3, 999.8, 1000.3, 1000.1, 999.4, 998.3, 9…
#> $ hr        <dbl> 73, 75, 74, 75, 66, 69, 56, 56, 60, 61, 64, 67, 68, 80, 66, …
#> $ stdvv     <dbl> 0.6, 0.5, 0.6, 1.1, 1.5, 1.6, 1.4, 1.7, 1.6, 1.7, 1.5, 1.6, …
#> $ ts        <dbl> 6.9, 7.3, 8.7, 9.6, 12.2, 12.1, 12.6, 12.8, 12.6, 12.0, 11.5…
#> $ pres_nmar <dbl> 1030.1, 1030.7, 1031.1, 1030.5, 1030.8, 1030.6, 1029.9, 1028…
#> $ tamin     <dbl> 7.8, 7.5, 8.3, 9.4, 10.6, 12.3, 12.2, 12.7, 12.6, 12.2, 11.8…
#> $ ta        <dbl> 7.9, 8.4, 9.5, 10.6, 12.7, 12.3, 12.8, 12.8, 12.6, 12.3, 11.…
#> $ tamax     <dbl> 8.6, 8.4, 9.6, 10.6, 12.7, 12.7, 12.8, 12.8, 12.8, 12.6, 12.…
#> $ tpr       <dbl> 3.4, 4.3, 5.1, 6.4, 6.5, 6.8, 4.3, 4.3, 5.0, 5.0, 5.1, 5.3, …
#> $ stddv     <dbl> 7, 11, 20, 29, 11, 8, 11, 7, 8, 7, 8, 8, 7, 30, 33, 31, 28, …
#> $ inso      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss5cm    <dbl> 6.8, 6.7, 6.7, 6.9, 7.3, 7.8, 8.2, 8.5, 8.7, 8.9, 9.0, 8.9, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss20cm   <dbl> 8.1, 8.1, 8.0, 8.0, 7.9, 7.9, 8.0, 8.1, 8.2, 8.3, 8.4, 8.6, …
```
