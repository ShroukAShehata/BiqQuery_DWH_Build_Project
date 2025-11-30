CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.fact_trips`
PARTITION BY trip_pickup_date
CLUSTER BY vendor_id, pickup_location_id, dropoff_location_id, total_amount AS
SELECT *
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
