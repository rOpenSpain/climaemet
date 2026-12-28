#' Forecast weather in municipalities
#'
#' Retrieves daily or hourly weather forecasts for one or more municipalities.
#'
#' @rdname aemet_forecast
#' @details Forecasts provided by the AEMET OpenData API have a complex
#' structure.
#' Although \CRANpkg{climaemet} returns a [tibble][tibble::tbl_df], each
#' forecast value is provided as a nested tibble.
#' The [aemet_forecast_tidy()] helper can unnest these values and provide a
#' single unnested tibble for the requested variable.
#'
#' If `extract_metadata = TRUE`, the function returns a simple
#' tibble describing each forecast field.
#'
#' @inheritParams aemet_last_obs verbose extract_metadata progress
#'
#' @param x A character vector of municipality codes to extract.
#'   For convenience, \CRANpkg{climaemet} provides these data in the
#'   [aemet_munic] dataset (see `municipio` field) as of January 2025.
#' @returns A nested [tibble][tibble::tbl_df]. Forecast values can be
#' extracted with [aemet_forecast_tidy()]. See also **Details**.
#'
#' @inheritSection aemet_api_key API key
#'
#' @seealso
#' - [aemet_munic] provides municipality codes.
#' - \CRANpkg{mapSpain} provides [`sf`][sf::st_sf] objects of municipalities
#'   through [mapSpain::esp_get_munic()]. See also **Examples**.
#'
#' @family forecasts
#' @encoding UTF-8
#' @export
#'
#' @examplesIf aemet_detect_api_key()
#'
#' # Select cities.
#' data("aemet_munic")
#' library(dplyr)
#' munis <- aemet_munic |>
#'   filter(municipio_nombre %in% c("Santiago de Compostela", "Lugo")) |>
#'   pull(municipio)
#'
#' daily <- aemet_forecast_daily(munis)
#'
#' # Metadata.
#' meta <- aemet_forecast_daily(munis, extract_metadata = TRUE)
#' glimpse(meta$campos)
#'
#' # Variables available.
#' aemet_forecast_vars_available(daily)
#'
#' # This is nested.
#' daily |>
#'   select(municipio, fecha, nombre, temperatura)
#'
#' # Select and unnest.
#' daily_temp <- aemet_forecast_tidy(daily, "temperatura")
#'
#' # This is not nested.
#' daily_temp
#'
#' # Wrangle and plot.
#' daily_temp_end <- daily_temp |>
#'   select(
#'     elaborado, fecha, municipio, nombre, temperatura_minima,
#'     temperatura_maxima
#'   ) |>
#'   tidyr::pivot_longer(cols = contains("temperatura"))
#'
#' # Plot.
#' library(ggplot2)
#' ggplot(daily_temp_end) +
#'   geom_line(aes(fecha, value, color = name)) +
#'   facet_wrap(~nombre, ncol = 1) +
#'   scale_color_manual(
#'     values = c("red", "blue"),
#'     labels = c("max", "min")
#'   ) +
#'   scale_x_date(
#'     labels = scales::label_date_short(),
#'     breaks = "day"
#'   ) +
#'   scale_y_continuous(
#'     labels = scales::label_comma(suffix = "º")
#'   ) +
#'   theme_minimal() +
#'   labs(
#'     x = "", y = "",
#'     color = "",
#'     title = "Forecast: 7-day temperature",
#'     subtitle = paste(
#'       "Forecast produced on",
#'       format(daily_temp_end$elaborado[1], usetz = TRUE)
#'     )
#'   )
#'
#' # Spatial data.
#' library(mapSpain)
#' library(sf)
#'
#' lugo_sf <- esp_get_munic(munic = "Lugo") |>
#'   select(LAU_CODE)
#'
#' daily_temp_end_lugo_sf <- daily_temp_end |>
#'   filter(nombre == "Lugo" & name == "temperatura_maxima") |>
#'   # Join by LAU_CODE.
#'   left_join(lugo_sf, by = c("municipio" = "LAU_CODE")) |>
#'   st_as_sf()
#'
#' ggplot(daily_temp_end_lugo_sf) +
#'   geom_sf(aes(fill = value)) +
#'   facet_wrap(~fecha) +
#'   scale_fill_gradientn(
#'     colors = c("blue", "red"),
#'     guide = guide_legend()
#'   ) +
#'   labs(
#'     main = "Forecast: 7-day max temperature",
#'     subtitle = "Lugo, ES"
#'   )
aemet_forecast_hourly <- function(
  x,
  verbose = FALSE,
  extract_metadata = FALSE,
  progress = TRUE
) {
  # 1. Call the API ----

  ## Metadata ----
  if (extract_metadata) {
    mun <- climaemet::aemet_munic
    x <- mun$municipio[1]

    meta <- get_metadata_aemet(
      apidest = aemet_endpoint_forecast("municipio/horaria", x),
      verbose = verbose
    )
    meta <- aemet_hlp_meta_forecast(meta)
    return(meta)
  }

  ## Data request ----

  final_result <- aemet_hlp_fetch_loop(
    x,
    function(id) {
      aemet_hlp_try_forecast(id, function(id) {
        aemet_forecast_hourly_single(id, verbose = verbose)
      })
    },
    progress = progress,
    verbose = verbose
  )

  final_result <- aemet_hlp_finalize_forecast(
    final_result,
    id_width = 5,
    preserve = c("id", "municipio")
  )

  final_result
}

#' Retrieve and unpack the hourly forecast for one municipality
#'
#' @param x The municipality identifier.
#' @param verbose Whether to display request details.
#' @returns A table of forecasts by date for the selected municipality.
#' @noRd
aemet_forecast_hourly_single <- function(x, verbose = FALSE) {
  if (is.numeric(x)) {
    x <- aemet_hlp_pad_integer(x, 5)
  }

  pred <- get_data_aemet(
    apidest = aemet_endpoint_forecast("municipio/horaria", x),
    verbose = verbose
  )

  pred$elaborado <- as.POSIXct(
    gsub("T", " ", pred$elaborado, fixed = TRUE),
    tz = "Europe/Madrid"
  )

  # Unnesting this dataset is complex.
  col_types <- get_col_first_class(pred)
  vars <- names(col_types[col_types %in% c("list", "data.frame")])

  first_lev <- tidyr::unnest(
    pred,
    col = dplyr::all_of(vars),
    names_sep = "_",
    keep_empty = TRUE
  )

  # Extract forecast days.
  pred_dia <- first_lev$prediccion_dia[[1]]
  pred_dia <- dplyr::as_tibble(pred_dia)
  pred_dia$fecha <- as.Date(pred_dia$fecha)
  master <- first_lev[, names(first_lev) != "prediccion_dia"]
  master_end <- dplyr::bind_cols(master, pred_dia)

  # Add the initial ID.
  master_end$municipio <- x
  master_end <- dplyr::relocate(
    master_end,
    dplyr::all_of("municipio"),
    .before = dplyr::all_of("nombre")
  )

  master_end
}
