# Create activity counts for a full day bout without metadata

This function creates a data frame with activity counts for a full day
bout. A full day bout is defined as an uninterrupted period of activity
with a length of at least `min_complete_day`. The function calls the
[`make_non_bout_window()`](https://rwalkbout.github.io/walkboutr/reference/make_non_bout_window.md),
[`make_smallest_bout_window()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_bout_window.md),
and
[`make_smallest_complete_day_activity()`](https://rwalkbout.github.io/walkboutr/reference/make_smallest_complete_day_activity.md)
functions to generate the activity counts for the non-bout window,
smallest bout window, and smallest complete day activity, respectively.

## Usage

``` r
make_full_day_bout_without_metadata()
```

## Value

A data frame with activity counts for a full day bout without metadata
