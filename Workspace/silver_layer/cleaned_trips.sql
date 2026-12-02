-- SILVER TABLE 1: CLEAN TRIPS

CREATE OR REFRESH MATERIALIZED VIEW silver_trips_clean (
    CONSTRAINT valid_distance
        EXPECT (distance_km > 0) ON VIOLATION DROP ROW,
    CONSTRAINT valid_rate
        EXPECT (rate_per_km >= 0) ON VIOLATION DROP ROW
)
AS
SELECT DISTINCT
    trip_id,
    customer_id,
    driver_id,
    trip_date,
    pickup_hour,
    COALESCE(INITCAP(TRIM(city)), 'Unknown') AS city,
    pickup_zone,
    region,
    INITCAP(TRIM(vehicle_type)) AS vehicle_type,
    INITCAP(TRIM(booking_channel)) AS booking_channel,
    distance_km,
    duration_min,
    rate_per_km,
    COALESCE(fare_amount, distance_km * rate_per_km) AS fare_amount,
    discount_amount,
    COALESCE(payment_method, 'Unknown') AS payment_method,
    payment_status,
    driver_payout,
    customer_rating,
    trip_type
FROM bronze_ride_trips;
