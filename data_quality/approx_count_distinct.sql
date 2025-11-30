
SELECT
    APPROX_COUNT_DISTINCT(vendor_id) AS unique_vendors,
    APPROX_COUNT_DISTINCT(pickup_location_id) AS unique_pickup_zones,
    APPROX_COUNT_DISTINCT(dropoff_location_id) AS unique_dropoff_zones,
    APPROX_COUNT_DISTINCT(trip_type) AS trip_types,
    APPROX_COUNT_DISTINCT(payment_type) AS payment_types,
    APPROX_COUNT_DISTINCT(rate_code) AS rate_codes,
FROM `e-commerce-dwh.ecom_ds.trips_raw`;