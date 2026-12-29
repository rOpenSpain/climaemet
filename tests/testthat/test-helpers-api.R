test_that("extract_content_type handles missing and JSON content types", {
  na_type <- mock_aemet_response('{"estado":404}', status = 404, type = "")
  expect_identical(extract_content_type(na_type), "<unknown>")
  json_type <- mock_aemet_response(
    '{"estado":404}',
    status = 404,
    type = "application/json"
  )

  expect_identical(extract_content_type(json_type), "application/json")
})

test_that("try_parse_resp parses JSON and preserves unknown responses", {
  na_type <- mock_aemet_response("a number, is = here", type = "")
  expect_s3_class(try_parse_resp(na_type), "httr2_response")

  list_type <- mock_aemet_response(jsonlite::toJSON(list(a = 1)), type = "")
  expect_identical(try_parse_resp(list_type), list(a = list(1L)))
})

test_that("delay_aemet_api increases delays as quota decreases", {
  tic <- Sys.time()
  delay_aemet_api(200)
  no_delay <- Sys.time() - tic

  tic <- Sys.time()
  delay_aemet_api(125)
  some_delay <- Sys.time() - tic

  tic <- Sys.time()
  delay_aemet_api(110)
  yes_delay <- Sys.time() - tic

  expect_true(yes_delay > some_delay)
  expect_true(some_delay > no_delay)
})

test_that("extract_content_type detects mislabeled images", {
  image_response <- function(bytes) {
    httr2::response(
      headers = list("content-type" = "application/json"),
      body = as.raw(bytes)
    )
  }

  gif <- image_response(c(0x47, 0x49, 0x46, 0x38, 0x39, 0x61))
  jpeg <- image_response(c(0xff, 0xd8, 0xff, 0xe0))
  png <- image_response(c(0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a))

  expect_identical(extract_content_type(gif), "image/gif")
  expect_identical(extract_content_type(jpeg), "image/jpeg")
  expect_identical(extract_content_type(png), "image/png")
  expect_identical(
    extract_content_type(mock_aemet_response("[]")),
    "application/json"
  )
  expect_identical(
    extract_content_type(image_response(integer(0))),
    "application/json"
  )
})

test_that("get_data_aemet returns raw bytes for the analysis map", {
  skip_if_no_aemet_api()

  image <- suppressMessages(get_data_aemet("/api/mapasygraficos/analisis"))
  skip_if(is.null(image), "Analysis map not available")
  expect_type(image, "raw")
  expect_identical(rawToChar(image[1:3]), "GIF")
})
