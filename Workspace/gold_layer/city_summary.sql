-- ==========================================
-- GOLD TABLE 2: CITY SUMMARY
-- ==========================================

CREATE OR REFRESH MATERIALIZED VIEW gold_city_summary AS

SELECT
    region,
    city,
    COUNT(*) AS trips,
    SUM(fare_amount - discount_amount) AS net_revenue,
    AVG(fare_amount - discount_amount) AS avg_fare_per_trip

FROM silver_trips_clean

GROUP BY region, city;
