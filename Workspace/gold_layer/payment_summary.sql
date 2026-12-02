-- ==========================================
-- GOLD TABLE 4: PAYMENT SUMMARY
-- ==========================================

CREATE OR REFRESH MATERIALIZED VIEW gold_payment_summary AS

SELECT
    payment_method,
    COUNT(*) AS trips,
    SUM(fare_amount - discount_amount) AS net_revenue,

    SUM(
        CASE
            WHEN payment_status = 'Pending'
            THEN fare_amount - discount_amount
            ELSE 0
        END
    ) AS pending_amount

FROM silver_trips_clean

GROUP BY payment_method;
