
-- ==========================================
-- GOLD TABLE 3: VEHICLE SUMMARY
-- ==========================================

CREATE OR REFRESH MATERIALIZED VIEW gold_vehicle_summary AS

SELECT
    vehicle_type,
    COUNT(*) AS trips,
    SUM(distance_km) AS total_km,
    SUM(fare_amount - discount_amount) AS net_revenue,
    AVG(customer_rating) AS avg_rating

FROM silver_trips_clean

GROUP BY vehicle_type;
