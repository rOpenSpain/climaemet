# Make direct calls to the AEMET OpenData API.

#' Query the AEMET OpenData API
#'
#' Retrieves data and metadata from AEMET and converts JSON responses to a
#' [tibble][tibble::tbl_df] when possible.
#'
#' @param apidest The endpoint path relative to the AEMET OpenData base URL,
#'   starting with `/api/`. See
#'   <https://opendata.aemet.es/dist/index.html>.
#'
#' @param verbose A logical value. If `TRUE`, displays information about the
#'   exchange between the client and server.
#'
#' @returns
#' A [tibble][tibble::tbl_df] when conversion succeeds. Otherwise, the result
#' is a [raw][base::raw] vector or a [character][base::character] string.
#' The result is `NULL` if the initial response lacks the requested link,
#' the final response has no body or the API reports a failure that the
#' package handles without raising an error.
#'
#' @source <https://opendata.aemet.es/dist/index.html>.
#'
#' @seealso
#' `vignette("extending-climaemet", package = "climaemet")` provides usage
#' examples.
#'
#' @family aemet_api
#'
#' @concept aemet_low
#'
#' @encoding UTF-8
#' @export
#'
#' @examplesIf aemet_detect_api_key()
#' # Run only when AEMET_API_KEY is detected.
#'
#' url <- "/api/valores/climatologicos/inventarioestaciones/todasestaciones"
#'
#' get_data_aemet(url)
#'
#' # Metadata.
#'
#' get_metadata_aemet(url)
#'
#' # Get data from any API endpoint.
#'
#' # Plain text.
#'
#' plain <- get_data_aemet("/api/prediccion/nacional/hoy")
#'
#' cat(plain)
#'
#' # An image.
#'
#' image <- get_data_aemet("/api/mapasygraficos/analisis")
#'
#' # Write and read.
#' tmp <- tempfile(fileext = ".gif")
#'
#' writeBin(image, tmp)
#'
#' gganimate::gif_file(tmp)
get_data_aemet <- function(apidest, verbose = FALSE) {
  # Manage the API key.
  apikey_detected <- aemet_detect_api_key()
  if (isFALSE(apikey_detected)) {
    cli::cli_abort("Configure an API key with {.fn climaemet::aemet_api_key}.")
  }
  aemet_hlp_validate_logical(verbose, "verbose")

  # 1. Initial request ----
  initial <- aemet_api_initial_call(apidest, verbose)
  response_initial <- initial$response
  apikey <- initial$apikey

  if (is.null(response_initial)) {
    return(NULL)
  }

  # Extract data to prepare the second request.
  results <- try_parse_resp(response_initial)

  if (is.null(results$datos)) {
    cli::cli_alert_warning(
      "Could not parse JSON. Returning {.code NULL}. Check the response."
    )
    return(NULL)
  }

  # 2. Get data from first call ----
  if (verbose) {
    cli::cli_h2("Requesting data")
  }

  # Prepare the second request.
  newapientry <- results$datos
  response_data <- aemet_api_call(
    newapientry,
    verbose,
    data_call = TRUE,
    apikey = apikey
  )

  if (!inherits(response_data, "httr2_response")) {
    return(NULL)
  }

  # Check that the data response has content.
  if (!httr2::resp_has_body(response_data)) {
    cli::cli_alert_warning(paste0(
      "The AEMET OpenData API request returned no body. ",
      "Skipping {.url {apidest}}."
    ))
    return(NULL)
  }

  # Guess the output because AEMET does not always provide correct MIME types.
  # Some JSON payloads are returned as "text/plain".

  mime_data <- extract_content_type(response_data)

  if (!grepl("json|plain|unknown", mime_data)) {
    cli::cli_alert_info("Response MIME type: {.val {mime_data}}.")
    cli::cli_alert(
      "Returning {.code raw} bytes. See also {.fn base::writeBin}."
    )

    raw <- httr2::resp_body_raw(response_data)
    return(raw)
  }

  if (grepl("unknown", mime_data, fixed = TRUE)) {
    results_data <- encode_text(rawToChar(httr2::resp_body_raw(response_data)))

    # Try to convert the response to a tibble.
    data_tibble_end <- try(
      dplyr::as_tibble(jsonlite::fromJSON(results_data)),
      silent = TRUE
    )

    if (inherits(data_tibble_end, "try-error")) {
      cli::cli_alert_info("Response MIME type: {.val {mime_data}}.")
      cli::cli_alert(
        "Returning {.code raw} bytes. See also {.fn base::writeBin}."
      )

      raw <- httr2::resp_body_raw(response_data)
      return(raw)
    }
  } else {
    results_data <- httr2::resp_body_string(response_data)
    # Try to convert the response to a tibble.
    data_tibble_end <- try(
      dplyr::as_tibble(jsonlite::fromJSON(results_data)),
      silent = TRUE
    )

    if (inherits(data_tibble_end, "try-error")) {
      cli::cli_alert_info("Response MIME type: {.val {mime_data}}.")
      cli::cli_alert("Returning a UTF-8 {.code character} string.")
      str <- httr2::resp_body_string(response_data)
      return(str)
    }
  }

  data_tibble_end
}

#' @rdname get_data_aemet
#' @name get_data_aemet
#'
#' @encoding UTF-8
#' @export
get_metadata_aemet <- function(apidest, verbose = FALSE) {
  # Manage the API key.
  apikey_detected <- aemet_detect_api_key()
  if (isFALSE(apikey_detected)) {
    cli::cli_abort("Configure an API key with {.fn climaemet::aemet_api_key}.")
  }
  aemet_hlp_validate_logical(verbose, "verbose")

  # 1. Initial request ----
  initial <- aemet_api_initial_call(apidest, verbose)
  response_initial <- initial$response
  apikey <- initial$apikey

  if (is.null(response_initial)) {
    return(NULL)
  }

  # Extract data to prepare the second request.
  results <- try_parse_resp(response_initial)

  if (is.null(results$metadatos)) {
    cli::cli_alert_warning(
      "Could not parse JSON. Returning {.code NULL}. Check the response."
    )
    return(NULL)
  }

  # 2. Get data from first call ----
  if (verbose) {
    cli::cli_h2("Requesting metadata")
  }

  # Prepare the second request.
  newapientry <- results$metadatos
  response_data <- aemet_api_call(
    newapientry,
    verbose,
    data_call = TRUE,
    apikey = apikey
  )

  if (!inherits(response_data, "httr2_response")) {
    return(NULL)
  }

  # Check that the metadata response has content.
  if (!httr2::resp_has_body(response_data)) {
    cli::cli_alert_warning(paste0(
      "The AEMET OpenData API request returned no body. ",
      "Skipping {.url {apidest}}."
    ))
    return(NULL)
  }

  # Guess the output because AEMET does not always provide correct MIME types.
  # Some JSON payloads are returned as "text/plain".

  mime_data <- extract_content_type(response_data)

  # Handle unexpected MIME types.

  if (!grepl("json|plain|unknow", mime_data)) {
    cli::cli_alert_info("Response MIME type: {.val {mime_data}}.")
    cli::cli_alert(
      "Returning {.code raw} bytes. See also {.fn base::writeBin}."
    )
    raw <- httr2::resp_body_raw(response_data)
    return(raw)
  }

  try_list <- try_parse_resp(response_data)

  # Simplify arrays of metadata records while keeping nested fields together.
  if (is.list(try_list) && is.null(names(try_list))) {
    try_list <- jsonlite::parse_json(
      httr2::resp_body_string(response_data),
      simplifyVector = TRUE
    )
  }

  if (is.list(try_list)) {
    try_list <- try_list[lapply(try_list, length) > 0]
  }

  # Try to convert the response to a tibble.
  data_tibble_end <- try(dplyr::as_tibble(try_list), silent = TRUE)

  if (all(inherits(data_tibble_end, "tbl_df"), nrow(data_tibble_end) > 0)) {
    return(data_tibble_end)
  }

  # Fall back to a UTF-8 string if tibble conversion fails.

  cli::cli_alert_info("Response MIME type: {.val {mime_data}}.")
  cli::cli_alert("Returning a UTF-8 {.code character} string.")
  str <- httr2::resp_body_string(response_data)

  str
}

#' Send the initial request with the first API key that AEMET accepts
#'
#' Keys are tried from highest to lowest remaining quota. A key rejected with an
#' HTTP 401 response is skipped for the rest of the session. A key that reached
#' its request limit (HTTP 429) is only skipped for the current request.
#'
#' @inheritParams get_data_aemet
#' @returns A list with the `response` returned by `aemet_api_call()` and the
#'   `apikey` used. The HTTP 401 error is raised when every key is rejected. If
#'   the usable keys reached their limit, the first of them is retried.
#' @noRd
aemet_api_initial_call <- function(apidest, verbose = FALSE) {
  apikeys <- cache_apikeys(apidest)
  several <- length(apikeys) > 1
  limited <- character(0)

  if (verbose && several) {
    cli::cli_par()
    cli::cli_h1("{.pkg climaemet}: AEMET OpenData API call")
    cli::cli_par()
  }

  for (apikey in apikeys) {
    maskapi <- substr(apikey, nchar(apikey) - 3, nchar(apikey)) # nolint
    if (verbose && several) {
      cli::cli_alert_info("Using API key {.val {paste0('XXXX...', maskapi)}}.")
    }

    response <- tryCatch(
      aemet_api_call(apidest, verbose, apikey = apikey, wait = !several),
      httr2_http_401 = identity,
      climaemet_http_429 = identity
    )

    if (inherits(response, "httr2_http_401")) {
      reject_apikey(apikey)
      reason <- "was rejected" # nolint
    } else if (inherits(response, "climaemet_http_429")) {
      limited <- c(limited, apikey)
      reason <- "reached its request limit" # nolint
    } else {
      return(list(response = response, apikey = apikey))
    }

    if (apikey != apikeys[length(apikeys)]) {
      cli::cli_alert_warning(paste0(
        "API key {.val {paste0('XXXX...', maskapi)}} {reason}. ",
        "Trying the next one."
      ))
    }
  }

  if (length(limited) < 1) {
    rlang::cnd_signal(response)
  }

  # Wait for the quota when no other key is available.
  response <- aemet_api_call(apidest, verbose, apikey = limited[1])
  list(response = response, apikey = limited[1])
}

#' Send a request to the AEMET OpenData API
#'
#' @inheritParams get_data_aemet verbose
#' @param apidest An endpoint path or a full URL when `data_call = TRUE`.
#' @param data_call Whether to request data or metadata from the full URL
#'   supplied by the initial response.
#' @param apikey An AEMET OpenData API key.
#' @param wait Whether to wait and retry after an HTTP 429 response. If `FALSE`,
#'   an error of class `climaemet_http_429` is raised instead.
#' @returns An [httr2::response] on success or `NULL` after reporting a failed
#'   request. An HTTP 401 response triggers [`httr2::resp_check_status()`].
#'
#' @noRd
aemet_api_call <- function(
  apidest,
  verbose = FALSE,
  data_call = FALSE,
  apikey = NULL,
  wait = TRUE
) {
  if (is.null(apikey)) {
    cli::cli_abort("{.arg apikey} cannot be {.code NULL}.")
  }

  realm <- substr(apikey, nchar(apikey) - 10, nchar(apikey) + 1) # nolint

  # Prepare the initial request.
  if (data_call) {
    req1 <- httr2::request(apidest)
  } else {
    req1 <- httr2::request("https://opendata.aemet.es/opendata")
    req1 <- httr2::req_url_path_append(req1, apidest)
  }
  req1 <- httr2::req_headers(req1, api_key = apikey)
  req1 <- httr2::req_error(req1, is_error = function(x) {
    FALSE
  })

  # Increase the timeout.
  req1 <- aemet_hlp_req_timeout(req1)
  req1 <- httr2::req_throttle(
    req1,
    capacity = 40,
    fill_time_s = 60,
    realm = realm
  )

  # Perform the request.
  if (verbose) {
    cli::cli_alert_info("Requesting {.url {req1$url}}.")
  }

  response <- httr2::req_perform(req1)
  # Add an extra delay based on the remaining request count.
  msg_count <- as.numeric(aemet_hlp_remaining(response))

  # Update the local quota database with the remaining request count.
  if (length(msg_count) > 0) {
    store_quota(apikey, apidest, msg_count)
  }
  delay_aemet_api(msg_count)

  # Parse API messages.

  parsed_resp <- extract_resp_code(response)
  msg <- NULL

  if ("estado" %in% names(parsed_resp)) {
    parsed_code <- parsed_resp$estado
  } else {
    parsed_code <- parsed_resp
  }

  if ("descripcion" %in% names(parsed_resp)) {
    msg <- parsed_resp$descripcion
  }

  # Return early for 404 responses.
  if (parsed_code == 404) {
    if (is.null(msg)) {
      msg <- "Not found."
    }

    cli::cli_alert_danger("HTTP status {.val {parsed_code}}:")
    cli::cli_bullets(c(" " = "{.emph {msg}}"))
    return(NULL)
  }

  if (parsed_code == 401) {
    if (is.null(msg)) {
      msg <- "The API key is not valid. Try a new one."
    }
    cli::cli_alert_danger("{.emph {msg}}")
    httr2::resp_check_status(response)
  }

  if (parsed_code == 429 && !wait) {
    store_quota(apikey, apidest, 0)
    cli::cli_abort("API rate limit reached.", class = "climaemet_http_429")
  }

  # Retry transient API errors.
  if (parsed_code %in% c(429, 500, 503)) {
    if (is.null(msg)) {
      msg <- "API rate limit reached."
    }
    cli::cli_alert_warning("HTTP status {.val {parsed_code}}:")
    cli::cli_bullets(c(" " = "{.emph {msg}}"))
    cli::cli_par()
    cli::cli_alert_info("Retrying.")
    req1 <- httr2::req_retry(
      req1,
      max_seconds = 60,
      is_transient = function(x) {
        httr2::resp_status(x) %in% c(429, 500, 503) # nocov
      }
    )

    response <- httr2::req_perform(req1)
  }

  aemet_hlp_final_response(response, verbose)
}

#' Read the remaining request count from a response
#'
#' AEMET replaced `Remaining-request-count` with `remaining-request-endpoint`,
#' which counts requests per API key and endpoint.
#'
#' @param response An [httr2::response] object.
#' @returns The header value or `NULL` if the response has no request count.
#' @noRd
aemet_hlp_remaining <- function(response) {
  remain <- httr2::resp_header(response, "remaining-request-endpoint")
  if (is.null(remain)) {
    remain <- httr2::resp_header(response, "Remaining-request-count")
  }
  remain
}

#' Sort the API keys by remaining quota
#'
#' Keys are read from the environment on each call, so changes take effect in
#' the current session.
#'
#' @param apidest The endpoint path of the request.
#' @returns A character vector of keys, from highest to lowest remaining quota
#'   for the endpoint. Rejected keys are omitted unless all were rejected.
#' @noRd
cache_apikeys <- function(apidest) {
  apikeys <- aemet_hlp_get_allkeys()
  # Drop invalid API keys.
  apikeys <- apikeys[!is.na(apikeys)]
  apikeys <- unique(apikeys[nchar(apikeys) > 10])

  if (length(apikeys) < 1) {
    cli::cli_abort(
      "Configure a valid API key with {.fn climaemet::aemet_api_key}."
    )
  }

  db <- get_db_apikeys()
  accepted <- setdiff(apikeys, db$rejected)
  if (length(accepted) > 0) {
    apikeys <- accepted
  }

  # Quotas are renewed every minute, so ignore older counts.
  current <- db$quota$endpoint == aemet_hlp_quota_group(apidest) &
    db$quota$time > Sys.time() - 60
  quota <- db$quota[current, ]
  remain <- quota$remain[match(apikeys, quota$apikey)]
  # Try keys without a recent count first.
  remain[is.na(remain)] <- Inf

  apikeys[order(remain, decreasing = TRUE)]
}

#' Identify the endpoint that shares a request quota
#'
#' AEMET counts requests per endpoint regardless of the identifiers and dates in
#' the path.
#'
#' @param apidest The endpoint path of the request.
#' @returns The path without the segments that contain digits.
#' @noRd
aemet_hlp_quota_group <- function(apidest) {
  segments <- strsplit(apidest, "/", fixed = TRUE)[[1]]
  paste(segments[!grepl("[0-9]", segments)], collapse = "/")
}

#' Locate the session quota database
#'
#' @returns The path to the database file.
#' @noRd
get_path_quota_db <- function() {
  file.path(climaemet_tempdir(), "dbapikey.rds")
}

#' Read the session quota database
#'
#' @returns A list with `quota`, a table of remaining request counts by API key
#'   and endpoint, and `rejected`, a character vector of rejected API keys.
#' @noRd
get_db_apikeys <- function() {
  db_file <- get_path_quota_db()
  if (file.exists(db_file)) {
    return(readRDS(db_file))
  }

  list(
    quota = dplyr::tibble(
      apikey = character(0),
      endpoint = character(0),
      remain = numeric(0),
      time = as.POSIXct(numeric(0))
    ),
    rejected = character(0)
  )
}

#' Store the remaining quota of an API key
#'
#' @param apikey An AEMET OpenData API key.
#' @param apidest The endpoint path of the request.
#' @param remain The remaining request count.
#' @param time The time of the request.
#' @returns `NULL` invisibly.
#' @noRd
store_quota <- function(apikey, apidest, remain, time = Sys.time()) {
  db <- get_db_apikeys()
  endpoint <- aemet_hlp_quota_group(apidest)
  old <- db$quota$apikey == apikey & db$quota$endpoint == endpoint
  db$quota <- dplyr::bind_rows(
    db$quota[!old, ],
    dplyr::tibble(
      apikey = apikey,
      endpoint = endpoint,
      remain = remain,
      time = time
    )
  )
  saveRDS(db, get_path_quota_db())
  invisible()
}

#' Record an API key rejected by AEMET
#'
#' @param apikey An AEMET OpenData API key.
#' @returns `NULL` invisibly.
#' @noRd
reject_apikey <- function(apikey) {
  db <- get_db_apikeys()
  db$rejected <- union(db$rejected, apikey)
  saveRDS(db, get_path_quota_db())
  invisible()
}

#' Check the final API response after retries
#'
#' @param response An [httr2::response] object.
#' @param verbose Whether to display request details.
#' @param call The calling environment for error messages.
#' @returns The response on success or `NULL` on a reported failure. An HTTP 401
#'   error aborts the request.
#' @noRd
aemet_hlp_final_response <- function(
  response,
  verbose,
  call = rlang::caller_env()
) {
  # Reparse the final response before returning it.
  parsed_resp <- extract_resp_code(response)
  msg <- NULL

  if ("estado" %in% names(parsed_resp)) {
    parsed_code <- parsed_resp$estado
  } else {
    parsed_code <- parsed_resp
  }

  if ("descripcion" %in% names(parsed_resp)) {
    msg <- parsed_resp$descripcion
  }

  if (parsed_code == 401) {
    if (is.null(msg)) {
      msg <- "The API key is not valid. Try a new one."
    }
    cli::cli_alert_danger("{.emph {msg}}")
    httr2::resp_check_status(response, error_call = call)
  }

  if (parsed_code != 200) {
    if (is.null(msg)) {
      msg <- httr2::resp_header(response, "aemet_mensaje")
    }
    if (is.null(msg)) {
      msg <- "API request failed."
    }
    cli::cli_alert_danger("HTTP status {.val {parsed_code}}:")
    cli::cli_bullets(c(" " = "{.emph {msg}}"))
    return(NULL)
  }

  msg_count <- aemet_hlp_remaining(response)
  if (verbose) {
    if (is.null(msg)) {
      msg <- httr2::resp_header(response, "aemet_mensaje")
    }
    if (is.null(msg)) {
      msg <- "OK"
    }
    cli::cli_alert_success("HTTP status {.val {parsed_code}}: {.emph {msg}}")
    cli::cli_par()
    if (!is.null(msg_count)) {
      cli::cli_alert_info("Remaining request count: {.val {msg_count}}.")
    }
  }

  response
}
