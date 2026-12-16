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
#> $ fint      <dttm> 2026-12-16 08:00:00, 2026-12-16 09:00:00, 2026-12-16 10:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 4.6, 5.4, 4.5, 4.2, 5.7, 6.1, 5.8, 6.3, 5.2, 4.6, 5.9, 6.2, …
#> $ vv        <dbl> 2.8, 3.4, 2.3, 2.3, 3.4, 3.8, 4.3, 4.2, 2.0, 3.8, 4.6, 2.7, …
#> $ dv        <dbl> 133, 137, 138, 105, 132, 131, 119, 95, 103, 118, 130, 127, 1…
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 118, 130, 128, 123, 118, 128, 133, 113, 78, 118, 128, 118, 1…
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 1000.1, 1000.1, 1000.1, 999.5, 998.2, 997.2, 996.0, 995.7, 9…
#> $ hr        <dbl> 100, 100, 100, 100, 97, 96, 97, 97, 96, 96, 98, 100, 100, 81…
#> $ stdvv     <dbl> 0.7, 0.6, 0.6, 0.5, 0.5, 0.6, 0.6, 0.8, 0.4, 0.5, 0.6, 0.6, …
#> $ ts        <dbl> 1.8, 2.0, 2.3, 3.0, 3.9, 4.2, 4.5, 4.3, 4.3, 3.4, 3.3, 3.5, …
#> $ pres_nmar <dbl> 1031.8, 1031.8, 1031.8, 1031.1, 1029.7, 1028.6, 1027.3, 1027…
#> $ tamin     <dbl> 0.8, 1.4, 1.3, 1.5, 2.0, 2.8, 3.0, 3.6, 3.6, 3.3, 3.0, 3.0, …
#> $ ta        <dbl> 1.4, 1.5, 1.5, 2.1, 2.9, 3.1, 3.6, 3.7, 3.8, 3.3, 3.0, 3.2, …
#> $ tamax     <dbl> 1.4, 1.6, 1.5, 2.1, 2.9, 3.2, 3.6, 3.9, 3.8, 3.8, 3.3, 3.2, …
#> $ tpr       <dbl> 1.5, 1.5, 1.5, 2.1, 2.5, 2.5, 3.2, 3.2, 3.2, 2.7, 2.7, 3.2, …
#> $ stddv     <dbl> 14, 12, 11, 15, 11, 10, 11, 10, 17, 8, 7, 15, 13, 17, 13, 21…
#> $ inso      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss5cm    <dbl> 6.6, 6.6, 6.6, 6.8, 7.0, 7.3, 7.5, 7.6, 7.6, 7.4, 7.2, 7.1, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss20cm   <dbl> 8.8, 8.7, 8.6, 8.6, 8.5, 8.5, 8.5, 8.5, 8.6, 8.6, 8.6, 8.6, …
```
