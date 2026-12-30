# Generate Data

``` r

library(walkboutr)
```

The `walkboutr` package has several functions to generate sample data so
that you can see how the package works in practice. We generate GPS data
and accelerometry data separately, as that is how you will provide your
data to `walkboutr`.

### GPS Data Generation

GPS data provided should contain the following columns and have the
relevant characteristics:

- **time** values should be in date-time format and be all non-missing
- **latitude** values should be between -90 and 90 and be all
  non-missing
- **longitude** values should be between -180 and 180 and be all
  non-missing
- **speed** values should all be positive, non-missing values in km/h

These data will be processed and later combined with accelerometry data
to generate walkbouts. \#### Generating sample GPS data

``` r

gps_data <- generate_gps_data(start_lat = 40.7128, start_long = 74.0060, start_time = lubridate::ymd_hms('2012-04-07 00:00:30'))
```

These sample GPS data meet all of the characteristics outlined above:

| time                | latitude | longitude |     speed |
|:--------------------|---------:|----------:|----------:|
| 2012-04-07 00:00:30 | 40.71280 |  74.00600 | 1.0116654 |
| 2012-04-07 00:01:00 | 40.71656 |  74.00976 | 0.6412646 |
| 2012-04-07 00:01:30 | 40.71973 |  74.01293 | 1.6616599 |
| 2012-04-07 00:02:00 | 40.72595 |  74.01915 | 2.0068013 |
| 2012-04-07 00:02:30 | 40.73376 |  74.02696 | 1.1009735 |
| 2012-04-07 00:03:00 | 40.73913 |  74.03233 | 2.7479587 |

`walkboutr` also has a function to generate a realistic walking route in
Seattle, which is simply meant to provide another example for generating
data and becoming familiar with the package:

``` r

seattle <- generate_walking_in_seattle_gps_data()
```

These data look exactly the same as the randomly generated sample GPS
data:

| time                | latitude | longitude |     speed |
|:--------------------|---------:|----------:|----------:|
| 2012-04-07 00:00:30 | 47.60620 | -122.3321 | 1.0116654 |
| 2012-04-07 00:01:00 | 47.60996 | -122.3283 | 0.6412646 |
| 2012-04-07 00:01:30 | 47.61313 | -122.3252 | 1.6616599 |
| 2012-04-07 00:02:00 | 47.61935 | -122.3189 | 2.0068013 |
| 2012-04-07 00:02:30 | 47.62716 | -122.3111 | 1.1009735 |
| 2012-04-07 00:03:00 | 47.63253 | -122.3058 | 2.7479587 |

#### Generating sample Accelerometry data

Accelerometry data provided should contain the following columns and
have the relevant characteristics:

- **time** values should be in date-time format and be all non-missing
- **activity_count** values should be the output of accelerometers and
  represent activity counts in CPE. These values should be non-missing
  and non-negative.

These data will be processed and later combined with the GPS data to
generate walkbouts.

There are more functions to generate accelerometry data so that you can
see the differences based on the size of the dataset. The following
functions are included for you to generate sample data:

For the purposes of this example, we will create generate the smallest
walk bout.

``` r

accelerometry_counts <- make_smallest_bout_without_metadata()
```

These sample accelerometry data meet all of the characteristics outlined
above:

| activity_counts | time                |
|----------------:|:--------------------|
|               0 | 2012-04-07 00:00:30 |
|               0 | 2012-04-07 00:01:00 |
|               0 | 2012-04-07 00:01:30 |
|               0 | 2012-04-07 00:02:00 |
|             500 | 2012-04-07 00:02:30 |
|             500 | 2012-04-07 00:03:00 |

#### Generating a full data frame of walk bouts

This function generates a data frame of walk bouts with accelerometry
and GPS data so that you can get an idea of how some of the top level
functions work. These data won’t be used directly by the package, but
are here to give you an idea of what a full dataset looks like as it
goes into the final steps of the package.

In order to generate these data, you can use the
`make_full_walk_bout_df` function:

``` r

walk_bouts <- make_full_walk_bout_df()
```

This dataset looks like this:

| time | latitude | longitude | speed | activity_counts | bout | non_wearing | complete_day |
|:---|---:|---:|---:|---:|---:|:---|:---|
| 2012-04-07 00:00:30 | 47.60620 | -122.3321 | 1.0116654 | 0 | NA | FALSE | FALSE |
| 2012-04-07 00:01:00 | 47.60996 | -122.3283 | 0.6412646 | 0 | NA | FALSE | FALSE |
| 2012-04-07 00:01:30 | 47.61313 | -122.3252 | 1.6616599 | 0 | NA | FALSE | FALSE |
| 2012-04-07 00:02:00 | 47.61935 | -122.3189 | 2.0068013 | 0 | NA | FALSE | FALSE |
| 2012-04-07 00:02:30 | 47.62716 | -122.3111 | 1.1009735 | 500 | 1 | FALSE | FALSE |
| 2012-04-07 00:03:00 | 47.63253 | -122.3058 | 2.7479587 | 500 | 1 | FALSE | FALSE |

Please see docs for each of these functions for generating data. The
full list of available functions is:

- [`generate_gps_data()`](https://rwalkbout.github.io/walkboutr/reference/generate_gps_data.md)
- [`generate_walking_in_seattle_gps_data()`](https://rwalkbout.github.io/walkboutr/reference/generate_walking_in_seattle_gps_data.md)
- [`make_smallest_bout_window()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_window.md)
- [`make_smallest_nonwearing_window()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_nonwearing_window.md)
- [`make_smallest_complete_day_activity()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_complete_day_activity.md)
- [`make_smallest_bout()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout.md)
- [`make_smallest_bout_without_metadata()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_without_metadata.md)
- [`make_smallest_bout_with_largest_inactive_period()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_with_largest_inactive_period.md)
- [`make_smallest_bout_with_smallest_non_wearing_period()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_with_smallest_non_wearing_period.md)
- [`make_full_day_bout()`](https://rwalkbout.github.io/walkboutr/reference/make_full_day_bout.md)
- [`make_full_day_bout_without_metadata()`](https://rwalkbout.github.io/walkboutr/reference/make_full_day_bout_without_metadata.md)
- [`make_full_walk_bout_df()`](https://rwalkbout.github.io/walkboutr/reference/make_full_walk_bout_df.md)
