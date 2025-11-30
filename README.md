# NYC TLC Trips (New York City taxi and limousine trips)

## Overview
This project demonstrates a full Data Warehouse build using BigQuery, based on NYC TLC Trips. It covers:

- Data quality checks
- Dimension & fact tables
- SCD2 handling
- Partitioning and clustering
- Aggregations and KPIs
- Optimized BigQuery patterns (ARRAY, STRUCT, APPROX_COUNT_DISTINCT, SAFE_CAST)
- Materialized views for dashboard optimization

## Dataset
Copied into Raw table (Raw/Staging Zone): `trips_raw`  
Fields: `vendor_id, pickup_datetime, dropoff_datetime, rate_code, store_and_fwd_flag, passenger_count, trip_distance, trip_type, fare_amount, extra, mta_tax, tip_amount, tolls_amount, ehail_fee, airport_fee, total_amount, payment_type, distance_between_service, time_between_service, imp_surcharge, pickup_location_id, dropoff_location_id, data_file_year, data_file_month`


## Steps
1. Data Quality
   - Row counts, NULL checks, approx_count_distinct
   To check data quality after raw data loading before proceeding.
2. Build Dimensions
   - `dim_vendor`, `dim_payment`, `dim_rate_code`, `dim_trip_type`
3. Build Facts
   - `fact_trips` (partitioned by `trip_pickup_date`, 
   clustered by `vendor_id, pickup_location_id, dropoff_location_id, total_amount` as they are the columns more filtered)
4. Monthly & Daily Aggregates
5. SCD2 dimension
6. Optimized Queries
   - Partitioned/clustered, dry-run cost check, APPROX_COUNT_DISTINCT, ARRAY_AGG, STRUCT, SAFE_CAST
7. Analytics Examples
   - Nested analytics, pre-aggregated KPIs, materialized views
