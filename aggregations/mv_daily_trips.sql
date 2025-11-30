CREATE MATERIALIZED VIEW `e-commerce-dwh.ecom_ds.mv_daily_trips` AS
SELECT
    trip_pickup_date,
    vendor_id,
    COUNT(*) AS trips_count,
    SUM(total_amount) AS total_revenue,
    SUM(time_between_service) AS norides_time
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY trip_pickup_date, vendor_id;
