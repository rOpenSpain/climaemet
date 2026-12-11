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
#> $ fint      <dttm> 2026-12-10 13:00:00, 2026-12-10 14:00:00, 2026-12-10 15:00:…
#> $ prec      <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, …
#> $ alt       <dbl> 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, 249, …
#> $ vmax      <dbl> 14.7, 16.2, 16.7, 13.5, 12.2, 12.7, 14.1, 16.0, 13.6, 11.7, …
#> $ vv        <dbl> 10.2, 11.2, 11.1, 9.2, 8.3, 8.5, 9.7, 11.2, 9.3, 8.9, 6.8, 8…
#> $ dv        <dbl> 313, 308, 308, 297, 291, 289, 316, 292, 283, 285, 288, 282, …
#> $ lat       <dbl> 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, 41.66056, …
#> $ dmax      <dbl> 315, 315, 305, 295, 285, 300, 308, 313, 288, 285, 290, 273, …
#> $ ubi       <chr> "ZARAGOZA  AEROPUERTO", "ZARAGOZA  AEROPUERTO", "ZARAGOZA  A…
#> $ pres      <dbl> 994.2, 993.6, 993.2, 993.4, 993.6, 993.7, 993.4, 993.5, 993.…
#> $ hr        <dbl> 59, 57, 57, 60, 67, 69, 67, 65, 65, 62, 64, 66, 68, 60, 50, …
#> $ stdvv     <dbl> 1.5, 1.5, 1.4, 1.5, 0.8, 1.2, 1.8, 1.2, 1.1, 1.0, 1.2, 1.0, …
#> $ ts        <dbl> 14.5, 14.6, 14.2, 12.7, 10.5, 9.9, 10.2, 9.9, 9.5, 10.4, 9.9…
#> $ pres_nmar <dbl> 1024.4, 1023.8, 1023.3, 1023.6, 1024.0, 1024.2, 1023.9, 1024…
#> $ tamin     <dbl> 12.9, 13.4, 13.9, 13.2, 11.5, 10.8, 10.8, 10.8, 10.3, 10.5, …
#> $ ta        <dbl> 13.4, 14.0, 14.0, 13.2, 11.5, 10.8, 11.1, 10.8, 10.5, 11.2, …
#> $ tamax     <dbl> 13.4, 14.0, 14.0, 14.0, 13.2, 11.5, 11.1, 11.3, 10.8, 11.4, …
#> $ tpr       <dbl> 5.6, 5.6, 5.6, 5.6, 5.6, 5.3, 5.1, 4.5, 4.1, 4.1, 4.3, 4.5, …
#> $ stddv     <dbl> 8, 7, 7, 7, 6, 6, 9, 6, 6, 6, 8, 6, 9, 42, 24, 26, 23, 17, 1…
#> $ inso      <dbl> 60.0, 60.0, 60.0, 60.0, 19.5, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, …
#> $ tss5cm    <dbl> 9.2, 9.8, 10.0, 10.0, 9.8, 9.5, 9.2, 9.0, 8.9, 8.8, 8.8, 8.7…
#> $ pacutp    <dbl> 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, NA, NA, NA, NA, NA, N…
#> $ tss20cm   <dbl> 8.1, 8.3, 8.5, 8.7, 8.9, 9.0, 9.1, 9.2, 9.2, 9.2, 9.2, 9.2, …
```
