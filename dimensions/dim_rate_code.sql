CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.dim_rate_code` AS
SELECT DISTINCT
    rate_code,
    CASE rate_code
        WHEN '1' THEN 'Standard rate'
        WHEN '2' THEN 'JFK'
        WHEN '3' THEN 'Newark'
        WHEN '4' THEN 'Nassau or Westchester'
        WHEN '5' THEN 'Negotiated fare'
        WHEN '6' THEN 'Group ride'
    END AS rate_description
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
