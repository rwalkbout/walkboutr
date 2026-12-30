# Outlier GPS data points This function identifies outlier GPS points for the bout radius calculation from a given set of latitude and longitude coordinates.

Outlier GPS data points This function identifies outlier GPS points for
the bout radius calculation from a given set of latitude and longitude
coordinates.

## Usage

``` r
outlier_gps_points(lat_long, dwellbout_radii_quantile)
```

## Arguments

- lat_long:

  A data frame containing the latitude and longitude coordinates for the
  GPS points.

- dwellbout_radii_quantile:

  The threshold for outliering GPS data points - any data points above
  the specified percentile are outliered.

## Value

A data frame containing the latitude and longitude coordinates for the
non-outlier GPS points.
