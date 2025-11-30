SELECT
    trip_pickup_date,
    COUNT(*) AS total_trips,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_fare,
    APPROX_COUNT_DISTINCT(vendor_id) AS unique_vendors
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY trip_pickup_date
ORDER BY trip_pickup_date DESC;
