test_that("ggwindrose validates inputs and returns wind rose plots", {
  expect_snapshot(error = TRUE, ggwindrose(speed = c(TRUE, FALSE)))
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = "atest")
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = seq(1, 3), stack_reverse = 45)
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = seq(1, 3), facet = 35)
  )

  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = seq(1, 3), facet = letters)
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = seq(1, 8))
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = seq(1, 3), direction = seq(401, 403))
  )

  speed <- climaemet::climaemet_9434_wind$velmedia
  direction <- climaemet::climaemet_9434_wind$dir

  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, n_directions = seq(1, 3))
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, n_speeds = seq(1, 3))
  )
  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, calm_wind = seq(1, 3))
  )

  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, legend_title = seq(1, 3))
  )

  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, speed_cuts = letters[1:3])
  )

  expect_snapshot(
    error = TRUE,
    ggwindrose(speed = speed, direction = direction, col_pal = "SOMECRAZY")
  )

  expect_snapshot(
    s <- ggwindrose(speed = speed, direction = direction, n_directions = 37)
  )
  expect_s3_class(s, "ggplot")

  expect_silent(
    s <- ggwindrose(
      speed = speed,
      direction = direction,
      stack_reverse = TRUE,
      facet = rep(c("A", "B"), length(direction) / 2),
      speed_cuts = c(min(speed) - 3, seq(3, 15, 2))
    )
  )
  expect_s3_class(s, "ggplot")
  expect_silent(
    s <- ggwindrose(
      speed = speed,
      direction = direction,
      facet = "unique",
      speed_cuts = seq(8, 15, 2)
    )
  )
  expect_s3_class(s, "ggplot")
})

test_that("ggwindrose labels the four cardinal directions clockwise", {
  rose <- ggwindrose(
    speed = 1:4,
    direction = c(0, 90, 180, 270),
    n_directions = 4
  )

  expect_equal(rose$scales$get_scales("x")$labels, c("N", "E", "S", "W"))
})

test_that("windrose helpers return plots from climate data", {
  local_mocked_bindings(
    aemet_daily_clim = function(station, ...) {
      mock_wind_data(station)
    },
    aemet_daily_period = function(station, ...) {
      mock_wind_data(station)
    },
    aemet_stations = function(...) {
      mock_aemet_stations()
    }
  )

  expect_snapshot(
    s <- windrose_days(
      "9434",
      start = "2000-12-01",
      end = "2000-12-31",
      speed_cuts = 4
    )
  )
  expect_s3_class(s, "ggplot")

  expect_snapshot(
    s <- windrose_period("9434", start = 2000, end = 2001, speed_cuts = 9)
  )
  expect_s3_class(s, "ggplot")
})
