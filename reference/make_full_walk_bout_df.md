# Create a data frame of walking bouts with GPS data

This function combines accelerometer and GPS data to create a data frame
of walking bouts. It generates a full day of activity with bouts of
minimum and non-bout periods, and GPS data for walking in Seattle. The
accelerometer data is processed into bouts using the
[`process_accelerometry_counts_into_bouts`](https://rwalkbout.github.io/walkboutr/reference/process_accelerometry_counts_into_bouts.md)
function. The GPS data is processed into epochs using the
[`process_gps_data_into_gps_epochs`](https://rwalkbout.github.io/walkboutr/reference/process_gps_data_into_gps_epochs.md)
function.

## Usage

``` r
make_full_walk_bout_df()
```

## Value

A data frame of walking bouts with GPS data

## Examples

``` r
make_full_walk_bout_df()
```
