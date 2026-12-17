# Regression tests for the fixes listed in NEWS.md under walkboutr 0.7.0.

start_time <- lubridate::ymd_hms("2012-04-07 00:00:30")

# A bout with `n_epochs` epochs, the first `n_gps` of which have a GPS observation
make_gps_bout <- function(bout, n_epochs, n_gps) {
  has_gps <- seq_len(n_epochs) <= n_gps
  data.frame(
    bout = bout,
    speed = ifelse(has_gps, 4, NA),
    latitude = ifelse(has_gps, 47.6, NA),
    longitude = ifelse(has_gps, -122.3, NA)
  )
}

test_that("evaluate_gps_completeness requires both the record count and the coverage ratio", {
  collated_arguments <- collate_arguments()
  walk_bouts <- dplyr::bind_rows(
    make_gps_bout(1, n_epochs = 5, n_gps = 2),    # 40% coverage, too few records
    make_gps_bout(2, n_epochs = 200, n_gps = 6),  # enough records, 3% coverage
    make_gps_bout(3, n_epochs = 25, n_gps = 5),   # exactly at both minimums
    make_gps_bout(4, n_epochs = 25, n_gps = 4),   # one record short
    make_gps_bout(5, n_epochs = 26, n_gps = 5),   # just under 20% coverage
    make_gps_bout(6, n_epochs = 10, n_gps = 0)    # no GPS at all
  )
  gps_completeness <- evaluate_gps_completeness(walk_bouts,
                                                collated_arguments$min_gps_obs_within_bout,
                                                collated_arguments$min_gps_coverage_ratio)
  expect_identical(gps_completeness$bout, c(1, 2, 3, 4, 5, 6))
  expect_identical(gps_completeness$complete_gps, c(FALSE, FALSE, TRUE, FALSE, FALSE, FALSE))
})

test_that("generate_bout_radius computes a radius for each bout", {
  collated_arguments <- collate_arguments()
  n <- 30
  # two bouts walking north from the same point, the second ten times as far
  walk_bouts <- data.frame(
    bout = rep(c(1, 2), each = n),
    latitude = c(47.6062 + seq_len(n) * 0.00001, 47.6062 + seq_len(n) * 0.0001),
    longitude = -122.3321 + rep(seq_len(n), 2) * 0.000001
  )
  bout_radii <- suppressWarnings(
    generate_bout_radius(walk_bouts, collated_arguments$dwellbout_radii_quantile))
  expect_identical(bout_radii$bout, c(1, 2))
  expect_false(anyNA(bout_radii$bout_radius))
  expect_gt(bout_radii$bout_radius[2], 5 * bout_radii$bout_radius[1])
  # each radius matches what the bout gives when processed alone
  for (b in c(1, 2)) {
    alone <- suppressWarnings(
      generate_bout_radius(walk_bouts[walk_bouts$bout == b, ], collated_arguments$dwellbout_radii_quantile))
    expect_equal(bout_radii$bout_radius[bout_radii$bout == b], alone$bout_radius)
  }
})

test_that("identify_complete_days counts epochs within each day", {
  # one full day followed by one hour of the next day, all worn, in UTC
  n_full_day <- 24 * 60 * 2
  n_partial_day <- 60 * 2
  accelerometry_counts <- data.frame(
    activity_counts = 100,
    non_wearing = FALSE,
    time = seq(lubridate::ymd_hms("2012-04-07 00:00:00"), by = "30 sec",
               length.out = n_full_day + n_partial_day)
  )
  acc <- identify_complete_days(accelerometry_counts, min_wearing_hours_per_day = 8,
                                epoch_length = 30, local_time_zone = "UTC")
  expect_identical(acc$complete_day, rep(c(TRUE, FALSE), times = c(n_full_day, n_partial_day)))
  expect_identical(names(acc), c("activity_counts", "non_wearing", "time", "complete_day"))
})

test_that("identify_non_wearing_periods keeps every non-wearing period", {
  collated_arguments <- collate_arguments()
  threshold <- collated_arguments$non_wearing_min_threshold_epochs
  activity_counts <- c(rep(0, threshold), rep(600, 10), rep(0, threshold - 1),
                       rep(600, 10), rep(0, threshold + 5))
  accelerometry_counts <- data.frame(
    activity_counts = activity_counts,
    time = seq(start_time, by = "30 sec", length.out = length(activity_counts))
  )
  acc <- identify_non_wearing_periods(accelerometry_counts, threshold)
  expected <- c(rep(TRUE, threshold), rep(FALSE, 10), rep(FALSE, threshold - 1),
                rep(FALSE, 10), rep(TRUE, threshold + 5))
  expect_identical(acc$non_wearing, expected)
  expect_identical(names(acc), c("activity_counts", "time", "non_wearing"))
})

test_that("generate_gps_data is reproducible for a given seed", {
  a <- generate_gps_data(47.6062, -122.3321, "2012-04-07 00:00:30", seed = 99)
  b <- generate_gps_data(47.6062, -122.3321, "2012-04-07 00:00:30", seed = 99)
  different_seed <- generate_gps_data(47.6062, -122.3321, "2012-04-07 00:00:30", seed = 100)
  expect_identical(a, b)
  expect_false(identical(a$speed, different_seed$speed))
})

test_that("generate_walking_in_seattle_gps_data starts in Seattle and uses its arguments", {
  seattle <- generate_walking_in_seattle_gps_data()
  expect_equal(seattle$latitude[1], 47.6062)
  expect_equal(seattle$longitude[1], -122.3321)
  expect_true(all(seattle$longitude < 0))

  elsewhere <- generate_walking_in_seattle_gps_data(start_lat = 45.5152, start_long = -122.6784,
                                                    start_time = "2020-01-01 12:00:00")
  expect_equal(elsewhere$latitude[1], 45.5152)
  expect_equal(elsewhere$longitude[1], -122.6784)
  expect_equal(as.numeric(elsewhere$time[1]),
               as.numeric(lubridate::ymd_hms("2020-01-01 12:00:00")))
})

test_that("collate_arguments rejects arguments it would otherwise ignore", {
  expect_error(collate_arguments(30), "must be named")
  expect_error(collate_arguments(epoch_length = 15, 500), "must be named")
  expect_error(collate_arguments(not_a_parameter = 1), "not_a_parameter")
  expect_error(collate_arguments(epoch_length = 15, collated_arguments = collate_arguments()),
               "epoch_length")
  expect_identical(collate_arguments(epoch_length = 15)$epoch_length, 15)
})

test_that("validate_gps_data accepts integer latitude and longitude", {
  gps_data <- data.frame(
    time = seq(start_time, by = "30 sec", length.out = 3),
    latitude = c(47L, 47L, 48L),
    longitude = c(-122L, -122L, -123L),
    speed = c(3, 4, 5)
  )
  expect_no_error(validate_gps_data(gps_data))
})

test_that("internal columns are not returned with the walk bouts", {
  walk_bouts <- suppressWarnings(identify_walk_bouts_in_gps_and_accelerometry_data(
    generate_walking_in_seattle_gps_data(), make_full_day_bout_without_metadata()))
  expect_false(any(c("inactive", "n_epochs_date") %in% names(walk_bouts)))
  expect_true(all(c("bout", "bout_category", "time", "activity_counts", "non_wearing",
                    "complete_day", "latitude", "longitude", "speed") %in% names(walk_bouts)))
})

test_that("generate_bout_plot plots only the requested bout", {
  plot <- suppressWarnings(generate_bout_plot(
    make_full_day_bout_without_metadata(), generate_walking_in_seattle_gps_data(), bout_number = 1))
  expect_s3_class(plot, "ggplot")
  bouts <- process_accelerometry_counts_into_bouts(make_full_day_bout_without_metadata())
  expect_identical(sort(plot$data$time), sort(bouts$time[bouts$bout == 1]))
})
