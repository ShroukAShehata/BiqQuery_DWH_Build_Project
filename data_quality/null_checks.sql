SELECT 
    SUM(CASE WHEN vendor_id IS NULL THEN 1 ELSE 0 END) AS vendor_nulls,
    SUM(CASE WHEN pickup_datetime IS NULL THEN 1 ELSE 0 END) AS pickup_time_nulls,
    SUM(CASE WHEN dropoff_datetime IS NULL THEN 1 ELSE 0 END) AS dropoff_time_nulls
    SUM(CASE WHEN total_amount IS NULL THEN 1 ELSE 0 END) AS total_amount_nulls
    SUM(CASE WHEN pickup_location_id IS NULL THEN 1 ELSE 0 END) AS dropoff_loc_nulls
    SUM(CASE WHEN dropoff_location_id IS NULL THEN 1 ELSE 0 END) AS dropoff_loc_nulls
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
