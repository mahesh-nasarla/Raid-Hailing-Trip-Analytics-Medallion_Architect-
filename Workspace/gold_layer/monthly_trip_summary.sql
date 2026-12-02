
-- ==========================================
-- GOLD TABLE 1: MONTHLY TRIP SUMMARY
-- ==========================================

CREATE OR REFRESH MATERIALIZED VIEW gold_monthly_trips AS

SELECT
    DATE_TRUNC('MONTH', trip_date) AS trip_month,
    COUNT(*) AS trips,
    SUM(distance_km) AS total_km,
    SUM(fare_amount - discount_amount) AS net_revenue,
    SUM(driver_payout) AS driver_payout,
    SUM(fare_amount - discount_amount)
        - SUM(driver_payout) AS platform_earnings

FROM silver_trips_clean

GROUP BY DATE_TRUNC('MONTH', trip_date);
