#' Pause between requests based on the remaining quota
#'
#' @param counts The remaining request count from the response header.
#' @returns `NULL` after any applicable delay.
#' @noRd
delay_aemet_api <- function(counts) {
  # Check remaining requests and delay to avoid API throttling.
  remain <- as.integer(counts)
  if (any(is.null(remain), is.na(remain), length(remain) == 0)) {
    return(NULL)
  }

  if (remain %in% seq(105, 120)) {
    Sys.sleep(1)
  }
  if (remain %in% seq(120, 130)) {
    Sys.sleep(0.25)
  }
  NULL
}

#' Parse responses with misleading MIME types
#'
#' Tries to parse JSON even when the server labels it as `text/plain`.
#'
#' @param resp An [httr2::response] object.
#' @returns The parsed JSON value or the original response if the content type
#'   is unsupported or parsing fails.
#' @noRd
try_parse_resp <- function(resp) {
  mime_data <- extract_content_type(resp)
  if (!grepl("json|plain|unknown", mime_data)) {
    return(resp)
  }

  # Try to parse as JSON.
  resp_parsed <- try(
    httr2::resp_body_json(resp, check_type = FALSE),
    silent = TRUE
  )

  if (!inherits(resp_parsed, "try-error")) {
    return(resp_parsed)
  }

  # Try another parsing strategy.
  resp_parsed <- try(
    jsonlite::fromJSON(httr2::resp_body_string(resp)),
    silent = TRUE
  )

  if (!inherits(resp_parsed, "try-error")) {
    return(resp_parsed)
  }

  # Last parsing attempt.

  txt <- try(rawToChar(httr2::resp_body_raw(resp)), silent = TRUE)
  if (inherits(txt, "try-error")) {
    return(resp)
  }
  # Ensure text is parsed with the expected encoding.
  txt <- encode_text(txt)
  resp_parsed <- try(jsonlite::fromJSON(txt), silent = TRUE)
  if (inherits(resp_parsed, "try-error")) {
    return(resp)
  }

  resp_parsed # nocov
}

#' Extract the response code
#'
#' Checks the `aemet_estado` header first, then the response body and finally
#' the HTTP status.
#'
#' @param resp An [httr2::response] object.
#' @returns A list containing `estado` when available or the numeric HTTP
#'   status code otherwise.
#' @noRd
extract_resp_code <- function(resp) {
  # Look for messages in the header first.
  init <- list()
  init$estado <- httr2::resp_header(resp, "aemet_estado")
  init$descripcion <- httr2::resp_header(resp, "aemet_mensaje")

  if ("estado" %in% names(init)) {
    init$estado <- as.numeric(gsub("[^0-9]", "", init$estado))
    return(init)
  }

  # Otherwise, try the response body.
  try_parse_res <- try_parse_resp(resp)
  if (!inherits(try_parse_res, "list")) {
    return(httr2::resp_status(resp))
  }

  if ("estado" %in% names(try_parse_res)) {
    return(try_parse_res)
  }

  # If everything fails, use the response status.
  httr2::resp_status(resp)
}

#' Convert text using its inferred encoding
#'
#' @param txt Text from the response body.
#' @returns A character vector decoded with the inferred encoding.
#' @noRd
encode_text <- function(txt) {
  tmpf <- tempfile(fileext = ".txt")
  writeLines(txt, tmpf)
  # Guess most probable encoding and convert.
  enc <- readr::guess_encoding(tmpf)$encoding[1]
  unlink(tmpf)
  readr::parse_character(txt, locale = readr::locale(encoding = enc))
}

#' Read the response content type
#'
#' AEMET labels some images as JSON, so the first bytes of the body take
#' precedence over the header.
#'
#' @param x An [httr2::response] object.
#' @returns The MIME type or `"<unknown>"` if unavailable.
#' @noRd
extract_content_type <- function(x) {
  image <- detect_image_type(x)
  if (!is.null(image)) {
    return(image)
  }

  mime <- httr2::resp_content_type(x)
  if (is.na(mime)) {
    mime <- "<unknown>"
  }
  mime
}

#' Detect images from the first bytes of a response
#'
#' @param x An [httr2::response] object.
#' @returns The MIME type of a GIF, JPEG or PNG image, or `NULL` for any other
#'   content.
#' @noRd
detect_image_type <- function(x) {
  if (!httr2::resp_has_body(x)) {
    return(NULL)
  }

  body <- httr2::resp_body_raw(x)
  signatures <- list(
    "image/gif" = as.raw(c(0x47, 0x49, 0x46, 0x38)),
    "image/jpeg" = as.raw(c(0xff, 0xd8, 0xff)),
    "image/png" = as.raw(c(0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a))
  )

  for (type in names(signatures)) {
    signature <- signatures[[type]]
    if (identical(body[seq_along(signature)], signature)) {
      return(type)
    }
  }

  NULL
}
