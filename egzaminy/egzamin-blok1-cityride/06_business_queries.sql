-- 6.1

SELECT *
FROM mart.driver_leaderboard
WHERE rank_in_city <= 3;

-- 6.2

SELECT *
FROM mart.monthly_kpis
WHERE cancellation_rate_pct = (SELECT MAX(cancellation_rate_pct) FROM mart.monthly_kpis);

-- 6.3

SELECT rr.rider_id,
	rr.full_name
FROM raw.riders rr
LEFT JOIN staging.rides_clean src ON src.rider_id = rr.rider_id
WHERE src.ride_id IS NULL AND rr.signup_date IS NOT NULL

