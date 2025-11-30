CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.dim_payment` AS
SELECT DISTINCT
    payment_type,
    CASE payment_type
        WHEN '1' THEN 'Credit card'
        WHEN '2' THEN 'Cash'
        WHEN '3' THEN 'No charge'
        WHEN '4' THEN 'Dispute'
        WHEN '5' THEN 'Unknown'
        WHEN '6' THEN 'Voided trip'
    END AS payment_description
FROM `e-commerce-dwh.ecom_ds.trips_raw`;
