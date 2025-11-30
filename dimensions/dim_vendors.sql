CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.dim_vendor` AS
SELECT DISTINCT
    vendor_id,
    CASE vendor_id
        WHEN '1' THEN 'Creative Mobile Technologies, LLC'
        WHEN '2' THEN 'VeriFone Inc.'
    END AS vendor_name
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
