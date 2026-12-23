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
#> Rows: 25
#> Columns: 25
#> $ idema     <chr> "9434", "9434", "9434", "9434", "9434", "9434", "9434", "943…
#> $ lon       <dbl> -1.004167, -1.004167, -1.004167, -1.004167, -1.004167, -1.00…
#> $ fint      <dttm> 2026-12-23 06:00:00, 2026-12-23 07:00:00, 2026-12-23 08:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 12.5, 10.3, 11.0, 9.6, 14.2, 14.5, 15.2, 15.4, 14.2, 13.5, 1…
#> $ vv        <dbl> 6.2, 7.7, 5.5, 5.4, 10.0, 9.9, 10.7, 9.1, 8.5, 8.1, 6.7, 7.2…
#> $ dv        <dbl> 291, 309, 307, 307, 300, 302, 309, 313, 311, 312, 309, 309, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 308, 310, 303, 300, 295, 300, 313, 310, 323, 303, 315, 328, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 996.5, 997.0, 997.7, 998.4, 998.7, 999.3, 999.2, 999.2, 999.…
#> $ hr        <dbl> 84, 86, 82, 78, 74, 76, 73, 69, 70, 68, 74, 78, 82, 85, 85, …
#> $ stdvv     <dbl> 0.6, 1.0, 0.8, 0.7, 1.6, 1.2, 1.6, 1.5, 1.5, 1.3, 1.0, 1.2, …
#> $ ts        <dbl> 5.6, 6.2, 6.6, 8.6, 10.2, 9.9, 11.3, 11.9, 11.9, 12.2, 11.2,…
#> $ pres_nmar <dbl> 1027.5, 1028.0, 1028.6, 1029.2, 1029.5, 1030.1, 1029.9, 1029…
#> $ tamin     <dbl> 6.5, 6.5, 6.9, 7.4, 8.5, 9.9, 9.8, 10.7, 11.5, 11.7, 11.7, 1…
#> $ ta        <dbl> 6.5, 6.9, 7.4, 8.5, 9.9, 9.9, 10.7, 11.5, 11.7, 12.3, 11.7, …
#> $ tamax     <dbl> 7.3, 6.9, 7.4, 8.5, 9.9, 10.3, 10.7, 11.5, 11.8, 12.3, 12.3,…
#> $ tpr       <dbl> 3.9, 4.6, 4.5, 4.8, 5.5, 5.9, 6.1, 5.9, 6.4, 6.5, 7.3, 7.4, …
#> $ stddv     <dbl> 5, 6, 8, 8, 7, 7, 8, 9, 9, 9, 9, 8, 44, 18, 74, 21, 28, 47, …
#> $ inso      <dbl> 0.0, 0.0, 20.8, 60.0, 60.0, 19.7, 42.0, 59.7, 60.0, 60.0, 34…
#> $ tss5cm    <dbl> 6.7, 6.6, 6.5, 6.6, 6.9, 7.5, 7.8, 8.3, 8.7, 8.9, 9.0, 8.9, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 8.3, 8.2, 8.2, 8.1, 8.1, 8.0, 8.1, 8.1, 8.2, 8.4, 8.5, 8.6, …
```
