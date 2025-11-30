-- stores for each group (vendor_id, pickup_location_id) all matching trip_pickup_date, total_amount, passenger_count as an array 
SELECT
    vendor_id,
    pickup_location_id,
    ARRAY_AGG(STRUCT(trip_pickup_date, total_amount, passenger_count)) AS trips_array
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY vendor_id, pickup_location_id;
