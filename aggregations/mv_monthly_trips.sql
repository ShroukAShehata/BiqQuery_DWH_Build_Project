CREATE MATERIALIZED VIEW `e-commerce-dwh.ecom_ds.mv_monthly_trips` AS
SELECT
    DATE_TRUNC(trip_pickup_date, MONTH) AS month,
    vendor_id,
    COUNT(*) AS trips_count,
    SUM(total_amount) AS total_revenue,
    SUM(time_between_service) AS norides_time
FROM `e-commerce-dwh.ecom_ds.fact_trips`
GROUP BY month, vendor_id;
