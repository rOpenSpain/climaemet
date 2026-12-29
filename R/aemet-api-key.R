#' Configure AEMET OpenData API keys
#'
#' Sets one or more API keys for the current session. Set `install = TRUE` to
#' save the keys in the package configuration directory for future sessions.
#'
#' You can also set `AEMET_API_KEY` with `Sys.setenv()` for the current session
#' or add it to `.Renviron` for future sessions.
#'
#' @details
#' You can pass multiple `apikey` values as a character vector, such as
#' `c(api1, api2)`. In this case, multiple `AEMET_API_KEY` values are stored.
#' In each subsequent API call, \CRANpkg{climaemet} chooses the API key with
#' the highest remaining quota for the requested endpoint. If AEMET rejects a
#' key, for example because it has expired, or the key reaches its request
#' limit, the next one is used.
#'
#' The keys supplied replace any others set in the current session.
#'
#' This is useful when performing batch queries to avoid API throttling.
#'
#' # API key
#' Queries to the AEMET OpenData API require an API key. Use [aemet_api_key()]
#' to set it globally. Query timeout can be controlled with
#' `options(climaemet_timeout = 60)` (default value). See
#' [httr2::req_timeout()] for details.
#'
#' @param apikey A character vector of AEMET OpenData API keys. Acquire a key at
#'   <https://opendata.aemet.es/centrodedescargas/inicio>. You can install
#'   multiple API keys at once. See **Details**.
#' @param install A logical value. If `TRUE`, installs the key on your local
#'   machine for use in future sessions. Defaults to `FALSE`.
#' @param overwrite A logical value. If `TRUE` and `install = TRUE`, replaces
#'   the file containing the saved API keys.
#'
#' @returns [NULL][base::NULL], invisibly.
#'
#' @note
#' To locate the stored API key, run
#' `tools::R_user_dir("climaemet", "config")`.
#'
#' @family aemet_api
#' @concept aemet_auth
#'
#' @encoding UTF-8
#' @export
#'
#' @examples
#' # Do not run these examples.
#'
#' if (FALSE) {
#'   aemet_api_key("111111abc", install = TRUE)
#'
#'   # Check it with:
#'   Sys.getenv("AEMET_API_KEY")
#' }
#'
#' if (FALSE) {
#'   # Overwrite an existing key:
#'   aemet_api_key("222222abc", overwrite = TRUE, install = TRUE)
#'
#'   # Check it with:
#'   Sys.getenv("AEMET_API_KEY")
#' }
aemet_api_key <- function(apikey, overwrite = FALSE, install = FALSE) {
  # Validate inputs.
  if (!is.character(apikey)) {
    cli::cli_abort(paste0(
      "{.arg apikey} must be a character vector, ",
      "not {.obj_type_friendly {apikey}}."
    ))
  }
  aemet_hlp_validate_logical(overwrite, "overwrite")
  aemet_hlp_validate_logical(install, "install")

  apikey <- trimws(apikey)

  if (install) {
    api_file <- get_path_apikey_db()

    if (!file.exists(api_file) || overwrite) {
      # Create the file if needed.
      writeLines(apikey, con = api_file)
    } else {
      cli::cli_abort(paste0(
        "A stored API key already exists at {.file {api_file}}. ",
        "Set {.arg overwrite} to {.code TRUE} to replace it."
      ))
    }
  } else {
    cli::cli_alert_info(paste0(
      "To install your API key for use in future sessions, run ",
      "{.fn climaemet::aemet_api_key} with {.arg install} set to {.code TRUE}."
    ))
  }

  # Name and assign environment variables.
  nms <- seq_along(apikey)
  nms2 <- vapply(nms, aemet_hlp_api_key_name, FUN.VALUE = character(1))
  names(apikey) <- nms2

  # Replace the keys and quotas of the current session.
  current <- names(Sys.getenv())
  Sys.unsetenv(current[grepl("^AEMET_API", current)])
  unlink(get_path_quota_db())
  do.call(Sys.setenv, as.list(apikey))

  invisible()
}

#' Check for an AEMET OpenData API key
#'
#' Detects whether an API key is available in the current session. An existing
#' environment variable is preserved. Otherwise, a key stored permanently with
#' [aemet_api_key()] is loaded.
#'
#' @rdname aemet_detect_api_key
#'
#' @param ... Ignored.
#'
#' @returns [aemet_detect_api_key()] returns a [logical][base::logical]
#'   value, `TRUE` if an API key is available and `FALSE` otherwise.
#'   [aemet_show_api_key()] returns a [character][base::character] vector
#'   containing the available API keys.
#'
#' @family aemet_api
#' @concept aemet_auth
#'
#' @encoding UTF-8
#' @export
#'
#' @examples
#'
#' aemet_detect_api_key()
#'
#' # Caution: This may reveal API keys.
#' if (FALSE) {
#'   aemet_show_api_key()
#' }
aemet_detect_api_key <- function(...) {
  migrate_cache()
  allvar <- Sys.getenv()

  if (any(grepl("^AEMET_API", names(allvar)))) {
    TRUE
  } else {
    # If not set, try to retrieve it from the cache.
    api_file <- get_path_apikey_db()

    if (file.exists(api_file)) {
      cached_apikey <- readLines(api_file)

      # Handle an empty cached API key.
      cached_apikey <- cached_apikey[nzchar(cached_apikey, keepNA = TRUE)]
      if (length(cached_apikey) < 1 || anyNA(cached_apikey)) {
        return(FALSE)
      }

      # Name and assign environment variables.
      nms <- seq_along(cached_apikey)
      nms2 <- vapply(nms, aemet_hlp_api_key_name, FUN.VALUE = character(1))
      names(cached_apikey) <- nms2

      do.call(Sys.setenv, as.list(cached_apikey))

      TRUE
    } else {
      FALSE
    }
  }
}

#' @rdname aemet_detect_api_key
#' @encoding UTF-8
#' @export
aemet_show_api_key <- function(...) {
  # Expose the internal function.
  aemet_detect_api_key()
  aemet_hlp_get_allkeys(...)
}

#' Collect API keys from the current environment
#'
#' @param ... Unused.
#' @returns A character vector of nonempty values from AEMET_API variables.
#' @noRd
aemet_hlp_get_allkeys <- function(...) {
  allkeys <- Sys.getenv()[grepl("^AEMET_API", names(Sys.getenv()))]
  allkeys <- unname(as.character(allkeys))
  allkeys[nzchar(allkeys, keepNA = TRUE)]
}

#' Migrate the cache configuration from \CRANpkg{rappdirs} to \pkg{tools}
#'
#' Performs a one-time migration of the cache configuration.
#'
#' @param old A path to the old cache configuration directory.
#' @param new A path to the new cache configuration directory.
#' @param fname The name of the file containing the saved API keys.
#' @returns `NULL` invisibly.
#'
#' @noRd
migrate_cache <- function(
  old = climaemet_user_cache_dir("climaemet", "R"),
  new = climaemet_user_dir("climaemet", "config"),
  fname = "aemet_api_key"
) {
  old_fname <- file.path(old, fname)
  new_fname <- file.path(new, fname)
  old_fname_bk <- file.path(old, paste0("bk_", fname))

  # Leave a warning file.
  if (file.exists(old_fname)) {
    if (!file.exists(file.path(old, "README.md"))) {
      writeLines(
        c(
          "# climaemet now uses `tools::R_user_dir('climaemet', 'config')`.",
          "",
          "Cached keys are now stored in this folder:",
          new
        ),
        file.path(old, "README.md")
      )
    }

    file.copy(old_fname, old_fname_bk)
  }

  if (file.exists(new_fname)) {
    unlink(old_fname)
    return(invisible())
  }

  if (file.exists(old_fname)) {
    apikeys <- readLines(old_fname)

    aemet_api_key(apikeys, install = TRUE)
    unlink(old_fname)
  }

  invisible()
}

#' Locate the key file and create its directory if needed
#'
#' @param cachedir The configuration directory.
#' @param fname The key file name.
#' @returns The path to the key file.
#' @noRd
get_path_apikey_db <- function(
  cachedir = climaemet_user_dir("climaemet", "config"),
  fname = "aemet_api_key"
) {
  # Create the cache directory if needed.
  if (!dir.exists(cachedir)) {
    dir.create(cachedir, recursive = TRUE)
  }

  api_file <- file.path(cachedir, fname)
  api_file
}

#' Locate the user directory for the package
#'
#' @param package The package name.
#' @param which The directory type passed to `tools::R_user_dir()`.
#' @returns The user directory path.
#' @noRd
climaemet_user_dir <- function(package = "climaemet", which = "config") {
  tools::R_user_dir(package = package, which = which)
}

#' Locate the legacy cache for key migration
#'
#' @param appname The application name.
#' @param appauthor The application author.
#' @returns The cache directory path used by rappdirs.
#' @noRd
climaemet_user_cache_dir <- function(appname = "climaemet", appauthor = "R") {
  rappdirs::user_cache_dir(appname = appname, appauthor = appauthor)
}
