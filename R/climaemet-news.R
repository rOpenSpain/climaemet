#' Show the latest \CRANpkg{climaemet} news
#'
#' Opens the `NEWS` file for \CRANpkg{climaemet}.
#'
#' @returns [NULL][base::NULL], invisibly. This function is called for its
#'   side effect.
#'
#' @family helpers
#' @encoding UTF-8
#' @export
#'
#' @examples
#' \dontrun{
#' climaemet_news()
#' }
#'
climaemet_news <- function() {
  # nocov start
  file <- file.path(system.file(package = "climaemet"), "NEWS.md")
  file.show(file)
  # nocov end
}
