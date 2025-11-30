CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.fact_monthly_trips`
PARTITION BY DATE_TRUNC(trip_pickup_date, MONTH)
CLUSTER BY vendor_id, pickup_location_id, dropoff_location_id AS
SELECT
    vendor_id,
    pickup_location_id,
    dropoff_location_id,
    DATE_TRUNC(trip_pickup_date, MONTH) AS month,
    COUNT(*) AS trips_count,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_fare,
    SUM(passenger_count) AS total_passengers
    AVG(trip_distance / (TIMESTAMP_DIFF(dropoff_datetime, pickup_datetime, SECOND) / 3600)) AS avg_velocity_mph
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY vendor_id, pickup_location_id, dropoff_location_id, DATE_TRUNC(trip_pickup_date, MONTH);
