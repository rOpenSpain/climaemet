# AEMET conventional observation endpoints.

#' Latest observations from weather stations
#'
#' Retrieves the latest observations for one or more weather stations.
#'
#' @inheritParams get_data_aemet verbose
#'
#' @param station A character vector of station identifiers (see
#'   [aemet_stations()]) or `"all"` for all stations.
#' @param return_sf A logical value. If `TRUE`, attempts to convert the result
#'   to an [`sf`][sf::st_sf] object. Returns a [tibble][tibble::tbl_df] if
#'   \CRANpkg{sf} is unavailable or coordinates are missing.
#' @param progress A logical value. If `TRUE`, displays a progress bar in a
#'   dynamic terminal when `verbose = FALSE`.
#' @param extract_metadata A logical value. If `TRUE`, returns a
#'   [tibble][tibble::tbl_df] describing the response fields. See
#'   [get_metadata_aemet()].
#'
#' @returns A [tibble][tibble::tbl_df] or an [`sf`][sf::st_sf] object.
#'
#' @inheritSection aemet_api_key API key
#'
#' @seealso [aemet_stations()] for station identifiers.
#'
#' @family observations
#'
#' @export
#' @encoding UTF-8
#'
#' @examplesIf aemet_detect_api_key()
#' obs <- aemet_last_obs(c("9434", "3195"))
#' dplyr::glimpse(obs)
aemet_last_obs <- function(
  station = "all",
  verbose = FALSE,
  return_sf = FALSE,
  extract_metadata = FALSE,
  progress = TRUE
) {
  # 1. Validate inputs ----
  if (is.null(station)) {
    cli::cli_abort("{.arg station} cannot be {.obj_type_friendly {station}}.")
  }

  aemet_hlp_validate_logical(return_sf, "return_sf")
  aemet_hlp_validate_logical(verbose, "verbose")

  station <- as.character(station)

  # Use a simplified request for metadata.
  if (isTRUE(extract_metadata)) {
    if (tolower(station[1]) == "all") {
      station <- default_station
    }
    station <- station[1]
  }
  # 2. Call the API ----

  ## Metadata ----

  if (isTRUE(extract_metadata)) {
    final_result <- get_metadata_aemet(
      apidest = aemet_endpoint_last_obs("all"),
      verbose = verbose
    )
    return(final_result)
  }

  ## Data request ----

  station <- aemet_hlp_match_all(station)

  final_result <- aemet_hlp_fetch_loop(
    station,
    function(id) {
      get_data_aemet(apidest = aemet_endpoint_last_obs(id), verbose = verbose)
    },
    progress = progress,
    verbose = verbose
  )

  final_result <- aemet_hlp_finalize(final_result, "idema")

  # Prepare spatial output ----
  if (return_sf) {
    final_result <- aemet_hlp_sf(final_result, "lat", "lon", verbose)
  }

  final_result
}
