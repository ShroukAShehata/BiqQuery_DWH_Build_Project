

ALTER TABLE `e-commerce-dwh.ecom_ds.fact_trips`
ADD COLUMN trip_pickup_date DATE;

UPDATE `e-commerce-dwh.ecom_ds.fact_trips`
SET trip_pickup_date = DATE(pickup_datetime);
