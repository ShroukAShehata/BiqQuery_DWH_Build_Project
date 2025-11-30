CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.dim_trip_type` AS
SELECT DISTINCT
    trip_type,
    CASE trip_type
        WHEN '1' THEN 'Street-hail'
        WHEN '2' THEN 'Dispatch'
    END AS trip_type_description
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
