# Internal helper functions that are not exported.

#' Guess column formats
#'
#' @param tbl A [tibble][tibble::tbl_df].
#' @param preserve Names of columns to leave unchanged.
#' @param dec_mark The decimal separator.
#' @param group_mark The thousands separator.
#' @returns A [tibble][tibble::tbl_df].
#' @noRd
aemet_hlp_guess <- function(
  tbl,
  preserve = "",
  dec_mark = ",",
  group_mark = ""
) {
  for (i in names(tbl)) {
    if (typeof(tbl[[i]]) == "character" && !(i %in% preserve)) {
      tbl[i] <- readr::parse_guess(
        tbl[[i]],
        locale = readr::locale(
          decimal_mark = dec_mark,
          grouping_mark = group_mark
        ),
        na = "-"
      )
    }
  }
  tbl
}

#' Convert data to an `sf` object
#'
#' @param tbl A [tibble][tibble::tbl_df].
#' @param lat,lon Latitude and longitude column names.
#' @param verbose A logical value. If `TRUE`, displays messages.
#' @returns An [`sf`][sf::st_sf] object with point geometries in EPSG:4326.
#'   Returns the input if \CRANpkg{sf} is unavailable, either coordinate column
#'   is absent or any coordinates are missing.
#' @noRd
aemet_hlp_sf <- function(tbl, lat, lon, verbose = FALSE) {
  # Check whether `sf` is installed.
  # nocov start
  if (!requireNamespace("sf", quietly = TRUE)) {
    cli::cli_alert_warning(c(
      "{.pkg sf} is required for spatial conversion.",
      "Run {.run install.packages(\"sf\")}."
    ))
    cli::cli_alert_info("Returning a {.cls tibble}.")
    return(tbl)
  }
  # nocov end
  if (lat %in% names(tbl) && lon %in% names(tbl)) {
    if (anyNA(tbl[[lat]]) || anyNA(tbl[[lon]])) {
      cli::cli_alert_warning(
        "Found {.code NA} coordinates. Returning a {.cls tibble}."
      )
      return(tbl)
    }

    if (verbose) {
      cli::cli_alert_info("Converting to an {.cls sf} object with {.pkg sf}.")
    }

    out <- sf::st_as_sf(tbl, coords = c(lon, lat), crs = sf::st_crs(4326))
    if (verbose) {
      cli::cli_alert_success("Spatial conversion successful.")
    }
    out
  } else {
    cli::cli_alert_info(paste0(
      "Columns {.field {lat}} and {.field {lon}} not found. ",
      "Returning a {.cls tibble}."
    ))
    tbl
  }
}

# Default station for metadata.
default_station <- "9434"
