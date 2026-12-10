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
#> $ fint      <dttm> 2026-12-09 14:00:00, 2026-12-09 15:00:00, 2026-12-09 16:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 13.2, 12.5, 12.1, 11.3, 8.9, 8.9, 9.3, 8.6, 8.0, 5.7, 6.6, 6…
#> $ vv        <dbl> 8.8, 7.0, 7.1, 5.7, 4.9, 5.1, 4.7, 6.1, 3.7, 4.3, 3.9, 4.6, …
#> $ dv        <dbl> 314, 307, 309, 302, 309, 302, 309, 298, 294, 295, 290, 305, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 300, 310, 305, 303, 310, 305, 303, 305, 293, 305, 298, 305, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 998.0, 997.8, 997.9, 998.4, 998.5, 998.7, 999.0, 999.0, 999.…
#> $ hr        <dbl> 54, 53, 55, 59, 62, 65, 68, 71, 75, 81, 80, 78, 61, 60, 64, …
#> $ stdvv     <dbl> 1.4, 1.6, 1.5, 1.1, 1.0, 1.0, 0.8, 0.9, 0.6, 0.5, 0.5, 0.7, …
#> $ ts        <dbl> 12.7, 12.5, 10.9, 9.4, 8.7, 7.9, 7.8, 7.0, 5.8, 4.8, 4.6, 5.…
#> $ pres_nmar <dbl> 1028.5, 1028.3, 1028.5, 1029.1, 1029.3, 1029.5, 1029.8, 1029…
#> $ tamin     <dbl> 11.3, 11.9, 11.5, 10.3, 9.7, 8.9, 8.7, 7.9, 6.9, 5.7, 5.5, 5…
#> $ ta        <dbl> 11.9, 12.1, 11.5, 10.3, 9.7, 8.9, 8.7, 8.0, 6.9, 5.9, 5.6, 6…
#> $ tamax     <dbl> 11.9, 12.1, 12.1, 11.5, 10.6, 9.7, 9.0, 8.8, 8.0, 6.9, 6.4, …
#> $ tpr       <dbl> 2.9, 2.9, 2.9, 2.7, 2.9, 2.7, 3.0, 3.0, 2.9, 2.9, 2.5, 2.9, …
#> $ stddv     <dbl> 8, 10, 12, 10, 12, 9, 11, 7, 8, 7, 9, 7, 37, 29, 16, 10, 14,…
#> $ inso      <dbl> 60.0, 60.0, 60.0, 18.4, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0…
#> $ tss5cm    <dbl> 9.1, 9.2, 9.2, 9.0, 8.6, 8.3, 8.1, 7.9, 7.7, 7.4, 7.1, 6.9, …
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, NA, …
#> $ tss20cm   <dbl> 8.2, 8.4, 8.5, 8.7, 8.8, 8.9, 8.9, 8.9, 8.9, 8.8, 8.8, 8.7, …
```
