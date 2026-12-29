test_that("cache_apikeys rejects missing configured keys", {
  local_mocked_bindings(aemet_hlp_get_allkeys = function(...) {
    NULL
  })

  expect_null(aemet_hlp_get_allkeys())
  expect_snapshot(error = TRUE, cache_apikeys("endpoint"))
})

test_that("get_data_aemet rejects requests without an API key", {
  local_mocked_bindings(aemet_detect_api_key = function(...) {
    FALSE
  })

  expect_false(aemet_detect_api_key())
  expect_snapshot(error = TRUE, get_data_aemet(apidest = "testing"))
})

test_that("get_data_aemet parses JSON, text, and raw responses", {
  local_fake_api_key()

  httr2::local_mocked_responses(list(mock_aemet_response(
    '{"estado":404}',
    status = 404
  )))
  expect_null(get_data_aemet("endpoint"))

  httr2::local_mocked_responses(list(mock_aemet_response('{"estado":200}')))
  expect_snapshot(expect_null(get_data_aemet("endpoint")))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response('{"estado":404}', status = 404)
  ))
  expect_null(get_data_aemet("endpoint"))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    httr2::response(
      status_code = 200,
      headers = list("content-type" = "application/json"),
      body = raw()
    )
  ))
  expect_snapshot(expect_null(get_data_aemet("endpoint")))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response('[{"id":"a","value":1}]')
  ))
  out <- get_data_aemet("endpoint")
  expect_s3_class(out, "tbl_df")
  expect_identical(out$id, "a")

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response("GIF89a", type = "image/gif")
  ))
  expect_snapshot(raw <- get_data_aemet("endpoint"))
  expect_type(raw, "raw")

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response("plain text", type = "text/plain")
  ))
  expect_snapshot(string <- get_data_aemet("endpoint"))
  expect_identical(string, "plain text")

  local_fake_api_key(c("TEST_API_KEY_1234567890", "TEST_API_KEY_0987654321"))
  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response('[{"id":"a","value":1}]')
  ))
  expect_snapshot(out <- get_data_aemet("endpoint", verbose = TRUE))
  expect_s3_class(out, "tbl_df")

  local_fake_api_key(c("TEST_API_KEY_xxxxx", "TEST_API_KEY_yyyyy"))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response('[{"id":"a","value":1}]', type = "")
  ))
  expect_s3_class(get_data_aemet("endpoint"), "tbl_df")

  local_fake_api_key(c("TEST_API_KEY_platano", "TEST_API_KEY_fresa"))

  test_vector <- "a test vector"
  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response(test_vector, type = "")
  ))
  ss <- get_data_aemet("endpoint")
  expect_identical(rawToChar(ss), test_vector)
})

test_that("get_metadata_aemet rejects requests without an API key", {
  local_mocked_bindings(aemet_detect_api_key = function(...) {
    FALSE
  })
  expect_snapshot(error = TRUE, get_metadata_aemet("endpoint"))
})

test_that("get_metadata_aemet parses JSON, text, and raw responses", {
  local_fake_api_key()

  httr2::local_mocked_responses(list(mock_aemet_response(
    '{"estado":404}',
    status = 404
  )))
  expect_null(get_metadata_aemet("endpoint"))

  httr2::local_mocked_responses(list(mock_aemet_response('{"estado":200}')))
  expect_snapshot(expect_null(get_metadata_aemet("endpoint")))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response('{"estado":404}', status = 404)
  ))
  expect_null(get_metadata_aemet("endpoint"))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    httr2::response(
      status_code = 200,
      headers = list("content-type" = "application/json"),
      body = raw()
    )
  ))
  expect_snapshot(expect_null(get_metadata_aemet("endpoint")))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response('{"campos":[{"id":"a","descripcion":"b"}],"empty":[]}')
  ))
  out <- get_metadata_aemet("endpoint")
  expect_s3_class(out, "tbl_df")
  expect_identical(out$campos[[1]]$id, "a")

  local_fake_api_key(c("TEST_API_KEY_1234567890", "TEST_API_KEY_0987654321"))
  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response('{"campos":[{"id":"a","descripcion":"b"}]}')
  ))
  expect_snapshot(meta <- get_metadata_aemet("endpoint", verbose = TRUE))
  expect_s3_class(meta, "tbl_df")

  local_fake_api_key(c("TEST_API_KEY_EINSTEIN", "TEST_API_KEY_GALILEO"))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response('{"campos":[{"id":"a","descripcion":"b"}]}', type = "")
  ))

  expect_s3_class(get_metadata_aemet("endpoint"), "tbl_df")

  local_fake_api_key(c("TEST_API_KEY_MESSI", "TEST_API_KEY_CR7"))

  test_vector <- "a test vector"

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response(test_vector, type = "")
  ))

  ss <- get_metadata_aemet("endpoint")
  expect_identical(ss, test_vector)

  local_fake_api_key(c("TEST_API_KEY_MILIKI", "TEST_API_KEY_FOFO"))

  test_vector <- "a test vector"
  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response(test_vector, type = "gif")
  ))
  ss <- get_metadata_aemet("endpoint")
  expect_identical(rawToChar(ss), test_vector)
})

test_that("get_metadata_aemet preserves fields in a JSON array", {
  local_fake_api_key()
  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":200,"metadatos":"metadata-url"}'),
    mock_aemet_response(
      '[{"formato":"json","campos":[{"id":"id"},{"id":"nombre"}]}]'
    )
  ))

  meta <- get_metadata_aemet("endpoint")
  expect_s3_class(meta, "tbl_df")
  expect_identical(meta$formato, "json")
  expect_identical(meta$campos[[1]]$id, c("id", "nombre"))
})

test_that("aemet_api_call handles success and HTTP error statuses", {
  apikey <- local_fake_api_key()

  httr2::local_mocked_responses(list(mock_aemet_response(
    '{"estado":401}',
    status = 401
  )))
  expect_snapshot(error = TRUE, aemet_api_call("endpoint", apikey = apikey))

  httr2::local_mocked_responses(list(mock_aemet_response(
    '{"estado":404,"descripcion":"Not here"}',
    status = 404
  )))
  expect_snapshot(expect_null(aemet_api_call("endpoint", apikey = apikey)))

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":429}', status = 429),
    mock_aemet_response('{"estado":200}', status = 200)
  ))
  expect_s3_class(aemet_api_call("endpoint", apikey = apikey), "httr2_response")

  httr2::local_mocked_responses(list(
    mock_aemet_response('{"estado":429}', status = 429),
    mock_aemet_response('{"estado":401}', status = 401)
  ))
  expect_snapshot(error = TRUE, aemet_api_call("endpoint", apikey = apikey))

  httr2::local_mocked_responses(list(mock_aemet_response(
    "not json",
    status = 418
  )))
  expect_snapshot(expect_null(aemet_api_call("endpoint", apikey = apikey)))
})

test_that("aemet_api_call rejects missing keys and stores remaining quota", {
  expect_snapshot(error = TRUE, aemet_api_call(apidest = "fake"))
  apikey <- local_fake_api_key()

  httr2::local_mocked_responses(list(mock_aemet_response(
    '{"estado":200}',
    headers = list("Remaining-request-count" = "123")
  )))

  expect_snapshot(
    response <- aemet_api_call("endpoint", verbose = TRUE, apikey = apikey)
  )
  expect_s3_class(response, "httr2_response")
  expect_identical(get_db_apikeys()$quota$remain, 123)
})

test_that("aemet_hlp_remaining prefers the current header", {
  old <- list("Remaining-request-count" = "123")
  new <- list("remaining-request-endpoint" = "98")

  expect_null(aemet_hlp_remaining(mock_aemet_response()))
  expect_identical(
    aemet_hlp_remaining(mock_aemet_response(headers = old)),
    "123"
  )
  expect_identical(
    aemet_hlp_remaining(mock_aemet_response(headers = c(old, new))),
    "98"
  )
})

test_that("cache_apikeys sorts keys by the quota of each endpoint", {
  keys <- c("TEST_API_KEY_FIRST", "TEST_API_KEY_SECOND")
  local_fake_api_key(keys)
  daily <- "/api/prediccion/especifica/municipio/diaria/"
  hourly <- "/api/prediccion/especifica/municipio/horaria/"

  expect_identical(cache_apikeys(paste0(daily, "28079")), keys)

  store_quota(keys[1], paste0(daily, "28079"), 97)
  expect_identical(cache_apikeys(paste0(daily, "08019")), rev(keys))
  expect_identical(cache_apikeys(paste0(hourly, "28079")), keys)

  store_quota(keys[2], paste0(daily, "08019"), 96)
  expect_identical(cache_apikeys(paste0(daily, "28079")), keys)

  store_quota(keys[1], paste0(daily, "28079"), 95)
  expect_identical(cache_apikeys(paste0(daily, "28079")), rev(keys))
  expect_identical(nrow(get_db_apikeys()$quota), 2L)
})

test_that("get_data_aemet rotates keys with the current quota header", {
  keys <- c("TEST_API_KEY_FIRST", "TEST_API_KEY_SECOND")
  local_fake_api_key(keys)

  used <- vapply(
    98:95,
    function(remain) {
      first <- cache_apikeys("endpoint")[1]
      httr2::local_mocked_responses(list(
        mock_aemet_response(
          '{"estado":200,"datos":"data-url"}',
          headers = list("remaining-request-endpoint" = as.character(remain))
        ),
        mock_aemet_response('[{"id":"a","value":1}]')
      ))
      get_data_aemet("endpoint")
      first
    },
    FUN.VALUE = character(1)
  )

  expect_identical(used, rep(keys, 2))
})

test_that("get_data_aemet skips rejected keys", {
  keys <- c("TEST_API_KEY_FIRST", "TEST_API_KEY_SECOND")
  local_fake_api_key(keys)
  rejected <- mock_aemet_response('{"estado":401}', status = 401)

  httr2::local_mocked_responses(list(
    rejected,
    mock_aemet_response('{"estado":200,"datos":"data-url"}'),
    mock_aemet_response('[{"id":"a","value":1}]')
  ))
  expect_snapshot(out <- get_data_aemet("endpoint"))
  expect_s3_class(out, "tbl_df")
  expect_identical(cache_apikeys("other"), keys[2])

  # Every key is tried again when all were rejected.
  httr2::local_mocked_responses(list(rejected))
  expect_snapshot(error = TRUE, get_data_aemet("endpoint"))
  expect_identical(cache_apikeys("endpoint"), keys)
})

test_that("get_data_aemet tries other keys before waiting for the quota", {
  keys <- c("TEST_API_KEY_FIRST", "TEST_API_KEY_SECOND")
  local_fake_api_key(keys)
  limited <- mock_aemet_response('{"estado":429}', status = 429)
  first <- mock_aemet_response('{"estado":200,"datos":"data-url"}')
  data <- mock_aemet_response('[{"id":"a","value":1}]')

  httr2::local_mocked_responses(list(limited, first, data))
  expect_snapshot(out <- get_data_aemet("endpoint"))
  expect_s3_class(out, "tbl_df")

  # The key is not rejected, only moved to the end.
  expect_identical(get_db_apikeys()$rejected, character(0))
  expect_identical(cache_apikeys("endpoint"), rev(keys))
  expect_identical(cache_apikeys("other"), keys)

  # Wait when every key reached its limit.
  httr2::local_mocked_responses(list(limited, limited, limited, first, data))
  expect_snapshot(out <- get_data_aemet("endpoint"))
  expect_s3_class(out, "tbl_df")
})

test_that("cache_apikeys ignores outdated quotas", {
  keys <- c("TEST_API_KEY_FIRST", "TEST_API_KEY_SECOND")
  local_fake_api_key(keys)

  store_quota(keys[1], "endpoint", 0)
  expect_identical(cache_apikeys("endpoint"), rev(keys))

  store_quota(keys[1], "endpoint", 0, time = Sys.time() - 61)
  expect_identical(cache_apikeys("endpoint"), keys)
})
