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
#> $ fint      <dttm> 2026-12-03 02:00:00, 2026-12-03 03:00:00, 2026-12-03 04:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 5.6, 2.0, 1.7, 4.6, 4.5, 2.8, 2.7, 3.9, 4.1, 4.6, 3.0, 2.7, …
#> $ vv        <dbl> 1.8, 1.0, 0.8, 3.7, 1.7, 1.9, 1.3, 2.7, 3.4, 2.6, 2.0, 1.3, …
#> $ dv        <dbl> 251, 88, 348, 295, 277, 311, 321, 292, 304, 303, 312, 320, 1…
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 223, 255, 340, 290, 285, 295, 305, 290, 315, 310, 303, 305, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 1001.8, 1001.5, 1001.5, 1001.7, 1002.0, 1002.4, 1002.8, 1003…
#> $ hr        <dbl> 92, 93, 94, 92, 92, 90, 90, 85, 81, 80, 80, 78, 97, 99, 99, …
#> $ stdvv     <dbl> 0.3, 0.2, 0.4, 0.3, 0.2, 0.3, 0.4, 0.3, 0.2, 0.4, 0.3, 0.3, …
#> $ ts        <dbl> 6.6, 6.0, 6.1, 6.4, 6.7, 7.0, 7.4, 8.2, 8.9, 10.0, 10.8, 12.…
#> $ pres_nmar <dbl> 1032.9, 1032.7, 1032.7, 1032.9, 1033.2, 1033.5, 1033.9, 1034…
#> $ tamin     <dbl> 5.6, 6.0, 5.8, 5.9, 6.2, 6.5, 7.0, 7.2, 7.9, 8.5, 9.0, 9.5, …
#> $ ta        <dbl> 6.7, 6.0, 5.9, 6.2, 6.5, 7.0, 7.2, 7.9, 8.5, 9.1, 9.5, 10.3,…
#> $ tamax     <dbl> 6.7, 6.7, 6.0, 6.3, 6.5, 7.0, 7.3, 7.9, 8.5, 9.1, 9.5, 10.4,…
#> $ tpr       <dbl> 5.5, 5.0, 5.0, 5.0, 5.3, 5.5, 5.6, 5.5, 5.5, 5.8, 6.2, 6.7, …
#> $ stddv     <dbl> 8, 10, 18, 5, 7, 8, 18, 6, 10, 9, 10, 26, 28, 30, 35, 30, 23…
#> $ inso      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss5cm    <dbl> 7.6, 7.7, 7.8, 7.8, 7.8, 7.9, 7.9, 8.1, 8.3, 8.6, 9.0, 9.5, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 9.3, 9.2, 9.2, 9.2, 9.1, 9.1, 9.1, 9.1, 9.1, 9.2, 9.2, 9.3, …
```
