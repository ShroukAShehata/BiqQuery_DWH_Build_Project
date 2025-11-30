-- Count trips per vendor with distinct dropoff zones using ARRAY instead of normal COUNT(DISTINCT())
SELECT
    vendor_id,
    ARRAY_LENGTH(ARRAY_AGG(DISTINCT dropoff_location_id)) AS unique_dropoff_zones,
    SUM(total_amount) AS revenue_sum
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY vendor_id;
