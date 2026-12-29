# Get started with climaemet

**climaemet** provides access to meteorological observations, forecasts,
alerts and climatology data from the Spanish Meteorological Agency
(AEMET). It is part of [rOpenSpain](https://ropenspain.es/), a community
that develops **R** packages for working with Spanish public data.

## API key

### Get an API key

To download data from AEMET, obtain a free API key from the [**AEMET
OpenData** registration
page](https://opendata.aemet.es/centrodedescargas/altaUsuario).

Once you have your API key, you can use any of the following methods:

#### Set the API key with `aemet_api_key()`

This is the recommended option. Run:

``` r

aemet_api_key("YOUR_API_KEY", install = TRUE)
```

Using `install = TRUE` stores the API key on your local computer so it
is available in future **R** sessions.

#### Use an environment variable

Alternatively, set the API key as an environment variable for the
current session:

``` r

Sys.setenv(AEMET_API_KEY = "YOUR_API_KEY")
```

You need to run this command again after restarting **R**.

#### Modify your `.Renviron` file

You can also store the API key permanently in `.Renviron`. Open the file
with:

``` r

usethis::edit_r_environ()
```

Then add the following line:

    AEMET_API_KEY=YOUR_API_KEY

Save the file and restart **R** to load the key.

## Data formats

### Tabular results

**climaemet** returns tabular results as [**tibble**
objects](https://tibble.tidyverse.org/). The package also infers column
types when possible. For example, date and time columns are parsed as
date-time objects and numeric columns are parsed as doubles.

The following call returns a tibble:

``` r

# Inspect a tibble.

aemet_last_obs("9434")
#> # A tibble: 12 × 25
#>    idema   lon fint                 prec   alt  vmax    vv    dv   lat  dmax
#>    <chr> <dbl> <dttm>              <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 9434  -1.00 2026-12-28 22:00:00     0   249  12.5   7.4   293  41.7   308
#>  2 9434  -1.00 2026-12-28 23:00:00     0   249  12.3   7.9   290  41.7   290
#>  3 9434  -1.00 2026-12-29 00:00:00     0   249  14     7.3   287  41.7   300
#>  4 9434  -1.00 2026-12-29 01:00:00     0   249  12.1   8.3   289  41.7   303
#>  5 9434  -1.00 2026-12-29 02:00:00     0   249  14.3   7.9   290  41.7   305
#>  6 9434  -1.00 2026-12-29 03:00:00     0   249  13.1   9.1   298  41.7   303
#>  7 9434  -1.00 2026-12-29 04:00:00     0   249  13.6  10.4   296  41.7   295
#>  8 9434  -1.00 2026-12-29 05:00:00     0   249  14.8  11.1   300  41.7   303
#>  9 9434  -1.00 2026-12-29 06:00:00     0   249  16    10.6   300  41.7   298
#> 10 9434  -1.00 2026-12-29 07:00:00     0   249  15.4   6.9   298  41.7   303
#> 11 9434  -1.00 2026-12-29 08:00:00     0   249  11.1   7.9   294  41.7   290
#> 12 9434  -1.00 2026-12-29 09:00:00     0   249  13.2   7.6   289  41.7   283
#> # ℹ 15 more variables: ubi <chr>, pres <dbl>, hr <dbl>, stdvv <dbl>, ts <dbl>,
#> #   pres_nmar <dbl>, tamin <dbl>, ta <dbl>, tamax <dbl>, tpr <dbl>,
#> #   stddv <dbl>, inso <dbl>, tss5cm <dbl>, pacutp <dbl>, tss20cm <dbl>
```

### Spatial objects with sf

Data-access functions that support `return_sf = TRUE` can return spatial
**sf** objects. These objects use the EPSG:4326 coordinate reference
system (CRS), corresponding to the World Geodetic System 1984 (WGS 84),
with unprojected longitude and latitude coordinates:

``` r

# You need to install sf if it is not already installed.
# Run install.packages("sf") to install it.

library(ggplot2)
library(dplyr)

all_stations <- aemet_daily_clim(
  start = "2021-01-08",
  end = "2021-01-08",
  return_sf = TRUE
)

ggplot(all_stations) +
  geom_sf(aes(colour = tmed), shape = 19, size = 2, alpha = 0.95) +
  labs(
    title = "Average temperature in Spain",
    subtitle = "8 Jan 2021",
    color = "Mean temp.\n(°C)",
    caption = "Source: AEMET"
  ) +
  scale_colour_gradientn(
    colours = hcl.colors(10, "RdBu", rev = TRUE),
    breaks = c(-10, -5, 0, 5, 10, 15, 20),
    guide = "legend"
  ) +
  theme_bw() +
  theme(
    panel.border = element_blank(),
    plot.title = element_text(face = "bold"),
    plot.subtitle = element_text(face = "italic")
  )
```

![Point map of AEMET weather stations in Spain on 8 January 2021.
Longitude and latitude locate each station, with blue indicating lower
mean temperatures and red indicating higher temperatures, in degrees
Celsius. Inland stations are generally colder than southern coastal
stations and those in the Canary Islands. ](./spatial-1.png)

Example: temperature in Spain

## Additional features

Other package features include:

- Data functions accept vector inputs where the **AEMET OpenData API**
  supports them.
- [`get_metadata_aemet()`](https://ropenspain.github.io/climaemet/reference/get_data_aemet.md)
  retrieves metadata from arbitrary **AEMET OpenData API** endpoints.
- [`ggclimat_walter_lieth()`](https://ropenspain.github.io/climaemet/reference/ggclimat_walter_lieth.md)
  creates Walter-Lieth climate diagrams and is the default plotting
  method used by
  [`climatogram_normal()`](https://ropenspain.github.io/climaemet/reference/climatogram_normal.md)
  and
  [`climatogram_period()`](https://ropenspain.github.io/climaemet/reference/climatogram_period.md).
  [![Experimental](https://ropenspain.github.io/climaemet/reference/figures/lifecycle-experimental.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental).
  Set `ggplot2 = FALSE` to use
  [`climatol::diagwl()`](https://rdrr.io/pkg/climatol/man/diagwl.html)
  instead.
- Plotting functions accept additional options through `...`.
- The example datasets `climaemet_9434_climatogram`,
  `climaemet_9434_temp` and `climaemet_9434_wind` support the plotting
  examples.
