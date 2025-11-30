-- 2.1 Dim Staging
CREATE OR REPLACE TABLE `e-commerce-dwh.ecom_ds.stg_dim_vendor_current` AS
SELECT DISTINCT
  vendor_id,
  CASE vendor_id
    WHEN '1' THEN 'Creative Mobile Technologies, LLC'
    WHEN '2' THEN 'VeriFone Inc.'
    ELSE 'Unknown'
  END AS vendor_name,
  CURRENT_TIMESTAMP() AS extracted_at
FROM `e-commerce-dwh.ecom_ds.fact_trips`
WHERE vendor_id IS NOT NULL;



-- 2.2 SCD2 Dim
CREATE TABLE IF NOT EXISTS `e-commerce-dwh.ecom_ds.dim_vendor_scd2` (
    surrogate_key STRING,   -- UUID
    vendor_id STRING,
    vendor_name STRING,
    valid_from TIMESTAMP,
    valid_to TIMESTAMP,
    is_current BOOL
);


-- 2.3 SCD2 MERGE
MERGE INTO `e-commerce-dwh.ecom_ds.dim_vendor_scd2` AS dim
USING `e-commerce-dwh.ecom_ds.stg_dim_vendor_current` AS stg
ON dim.vendor_id = stg.vendor_id
AND dim.is_current = TRUE

-- If Attribute changed → add valid_to
WHEN MATCHED AND dim.vendor_name != stg.vendor_name THEN
  UPDATE SET
    dim.valid_to = CURRENT_TIMESTAMP(),
    dim.is_current = FALSE

-- Then Add the new attribute
WHEN NOT MATCHED THEN
  INSERT (
    surrogate_key,
    vendor_id,
    vendor_name,
    valid_from,
    valid_to,
    is_current
  )
  VALUES (
    GENERATE_UUID(),
    stg.vendor_id,
    stg.vendor_name,
    CURRENT_TIMESTAMP(),
    NULL,
    TRUE
  );
