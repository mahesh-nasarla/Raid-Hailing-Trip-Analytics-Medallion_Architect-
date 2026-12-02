-- SILVER TABLE 2: REJECTED TRIPS

CREATE OR REFRESH MATERIALIZED VIEW silver_trips_rejected
AS
SELECT *,
    CASE
        WHEN distance_km <= 0
            THEN 'Distance is zero or negative'
        WHEN rate_per_km < 0
            THEN 'Rate per km is negative'
    END AS reject_reason
FROM bronze_ride_trips
WHERE distance_km <= 0
   OR rate_per_km < 0;
