-- ==========================================
-- GOLD TABLE 5: DATA QUALITY SUMMARY
-- ==========================================

CREATE OR REFRESH MATERIALIZED VIEW gold_data_quality AS

SELECT
    COUNT(*) AS bronze_rows,

    COUNT(*) - COUNT(DISTINCT trip_id)
        AS duplicate_rows,

    SUM(CASE WHEN distance_km <= 0
        THEN 1 ELSE 0 END) AS invalid_distance_rows,

    SUM(CASE WHEN rate_per_km < 0
        THEN 1 ELSE 0 END) AS negative_rate_rows,

    SUM(CASE WHEN city IS NULL
        THEN 1 ELSE 0 END) AS missing_city_rows,

    SUM(CASE WHEN payment_method IS NULL
        THEN 1 ELSE 0 END) AS missing_payment_rows,

    SUM(CASE WHEN fare_amount IS NULL
        THEN 1 ELSE 0 END) AS missing_fare_rows,

    SUM(CASE WHEN customer_rating IS NULL
        THEN 1 ELSE 0 END) AS missing_rating_rows,

    (SELECT COUNT(*) FROM silver_trips_clean)
        AS clean_rows,

    (SELECT COUNT(*) FROM silver_trips_rejected)
        AS rejected_rows

FROM bronze_ride_trips;
