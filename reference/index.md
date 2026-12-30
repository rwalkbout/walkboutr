# Package index

## All functions

- [`add_date_and_format()`](https://rwalkbout.github.io/walkboutr/reference/add_date_and_format.md)
  : Add date and format to activity counts

- [`assign_epoch_start_time()`](https://rwalkbout.github.io/walkboutr/reference/assign_epoch_start_time.md)
  : Assign Epoch Start Time

- [`collate_arguments()`](https://rwalkbout.github.io/walkboutr/reference/collate_arguments.md)
  : Collate Arguments This function collates user-provided arguments
  with pre-defined parameters and constants.

- [`constants`](https://rwalkbout.github.io/walkboutr/reference/constants.md)
  :

  List of Constants `non_wearing_min_threshold_epochs` Number of
  consecutive epochs with activity counts of 0 that constitute a
  non_wearing period. `min_wearing_hours_per_day` Minimum number of
  hours in a day an individual must wear an accelerometer for the day to
  be considered complete. `min_gps_obs_within_bout` Minimum number of
  GPS observations within a bout for that bout to be considered to have
  complete GPS data. `min_gps_coverage_ratio` Minimum ratio of data
  points with versus without GPS data for the bout to be considered to
  have complete GPS data. `dwellbout_radii_quantile` Threshold for
  outliering GPS data points - any data points above the 95th percentile
  are outliered. `max_dwellbout_radii_ft` Maximum radius, in feet, of a
  bounding circle that would be considered a dwell bout (rather than a
  potential walk bout). `min_dwellbout_obs` Minimum number of
  observations to consider something a potential dwell bout.
  `max_walking_cpe` Maxiumum CPE value before the accelerometer is
  considered to be picking up on an activity other than walking.
  `min_walking_speed_km_h` Minimum speed considered walking.
  `max_walking_speed_km_h` Maximum speed considered walking.

- [`evaluate_gps_completeness()`](https://rwalkbout.github.io/walkboutr/reference/evaluate_gps_completeness.md)
  : Evaluate GPS completeness for each walking bout

- [`generate_bout_category()`](https://rwalkbout.github.io/walkboutr/reference/generate_bout_category.md)
  : Generate bout categories

- [`generate_bout_plot()`](https://rwalkbout.github.io/walkboutr/reference/generate_bout_plot.md)
  : Generate Bout Plot

- [`generate_bout_radius()`](https://rwalkbout.github.io/walkboutr/reference/generate_bout_radius.md)
  : Generate Bounding Circle Radius for Walking Bouts

- [`generate_gps_data()`](https://rwalkbout.github.io/walkboutr/reference/generate_gps_data.md)
  : Generate a dataset with date-time, speed, and latitude and longitude
  of someone moving through space on a walk in Seattle

- [`generate_walking_in_seattle_gps_data()`](https://rwalkbout.github.io/walkboutr/reference/generate_walking_in_seattle_gps_data.md)
  : Generate GPS data for a walking activity in Seattle, WA

- [`identify_bouts()`](https://rwalkbout.github.io/walkboutr/reference/identify_bouts.md)
  : Identify Bouts:

- [`identify_complete_days()`](https://rwalkbout.github.io/walkboutr/reference/identify_complete_days.md)
  : Identify complete wearing days This function identifies complete
  days based on accelerometry data by calculating the total number of
  epochs worn per day and comparing it to the minimum number of wearing
  epochs per day required to consider a day complete.

- [`identify_non_wearing_periods()`](https://rwalkbout.github.io/walkboutr/reference/identify_non_wearing_periods.md)
  : Identify non-wearing periods: This function identifies non-wearing
  periods in accelerometry data based on a threshold of consecutive
  epochs with activity counts of 0.

- [`identify_walk_bouts_in_gps_and_accelerometry_data()`](https://rwalkbout.github.io/walkboutr/reference/identify_walk_bouts_in_gps_and_accelerometry_data.md)
  : Identify walking bouts in GPS and accelerometry data:

- [`make_active_period()`](https://rwalkbout.github.io/walkboutr/reference/make_active_period.md)
  : Generate accelerometry datasets

- [`make_full_day_bout()`](https://rwalkbout.github.io/walkboutr/reference/make_full_day_bout.md)
  : Create activity counts for a full day bout

- [`make_full_day_bout_without_metadata()`](https://rwalkbout.github.io/walkboutr/reference/make_full_day_bout_without_metadata.md)
  : Create activity counts for a full day bout without metadata

- [`make_full_walk_bout_df()`](https://rwalkbout.github.io/walkboutr/reference/make_full_walk_bout_df.md)
  : Create a data frame of walking bouts with GPS data

- [`make_inactive_period()`](https://rwalkbout.github.io/walkboutr/reference/make_inactive_period.md)
  : Create an inactive period

- [`make_non_bout_window()`](https://rwalkbout.github.io/walkboutr/reference/make_non_bout_window.md)
  : Create a non-bout window

- [`make_smallest_bout()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout.md)
  : Make the smallest bout dataset

- [`make_smallest_bout_window()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_window.md)
  : Create the smallest bout window

- [`make_smallest_bout_with_largest_inactive_period()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_with_largest_inactive_period.md)
  : Generate a sequence of accelerometer counts representing the
  smallest bout with the largest inactive period

- [`make_smallest_bout_with_smallest_non_wearing_period()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_with_smallest_non_wearing_period.md)
  : Generate the smallest bout with the smallest non-wearing period
  dataset

- [`make_smallest_bout_without_metadata()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_without_metadata.md)
  : Create the smallest bout window without metadata

- [`make_smallest_complete_day_activity()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_complete_day_activity.md)
  : Generate an activity sequence for a complete day with minimal
  activity

- [`make_smallest_nonwearing_window()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_nonwearing_window.md)
  : Create smallest non-wearing window

- [`next_lat_long()`](https://rwalkbout.github.io/walkboutr/reference/next_lat_long.md)
  : Calculate next latitude and longitude based on current location,
  speed, direction, and time elapsed.

- [`outlier_gps_points()`](https://rwalkbout.github.io/walkboutr/reference/outlier_gps_points.md)
  : Outlier GPS data points This function identifies outlier GPS points
  for the bout radius calculation from a given set of latitude and
  longitude coordinates.

- [`parameters`](https://rwalkbout.github.io/walkboutr/reference/parameters.md)
  : Global parameters and constants

- [`process_accelerometry_counts_into_bouts()`](https://rwalkbout.github.io/walkboutr/reference/process_accelerometry_counts_into_bouts.md)
  : Process Accelerometry Counts into Bouts

- [`process_bouts_and_gps_epochs_into_walkbouts()`](https://rwalkbout.github.io/walkboutr/reference/process_bouts_and_gps_epochs_into_walkbouts.md)
  : Process bouts and GPS epochs into walk bouts

- [`process_gps_data_into_gps_epochs()`](https://rwalkbout.github.io/walkboutr/reference/process_gps_data_into_gps_epochs.md)
  : Convert GPS data into GPS epochs

- [`run_length_encode()`](https://rwalkbout.github.io/walkboutr/reference/run_length_encode.md)
  : Run Length Encoding:

- [`summarize_walk_bouts()`](https://rwalkbout.github.io/walkboutr/reference/summarize_walk_bouts.md)
  : Summarize walking bouts: This function summarizes walking bouts and
  calculates the median speed, complete day, non-wearing, bout start,
  and duration of each bout.

- [`validate_accelerometry_data()`](https://rwalkbout.github.io/walkboutr/reference/validate_accelerometry_data.md)
  : Validate accelerometry input data

- [`validate_gps_data()`](https://rwalkbout.github.io/walkboutr/reference/validate_gps_data.md)
  : Validate GPS data
