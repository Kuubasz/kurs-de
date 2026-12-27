-- 6.1

SELECT *
FROM mart.driver_leaderboard
WHERE rank_in_city <= 3;

-- 6.2

SELECT *
FROM mart.monthly_kpis
WHERE cancellation_rate_pct = (SELECT MAX(cancellation_rate_pct) FROM mart.monthly_kpis);

-- 6.3

SELECT rr.rider_id, rr.full_name
FROM raw.riders rr
LEFT JOIN staging.rides_clean src ON src.rider_id = rr.rider_id AND src.status = 'completed'
WHERE src.ride_id IS NULL;


-- 6.4

WITH all_rides AS (
	SELECT sre.city_name, src.duration_min, src.distance_km, src.fare, sre.rating
	FROM staging.rides_clean src
	JOIN staging.rides_enriched sre ON sre.ride_id = src.ride_id
	WHERE src.duration_min IS NOT NULL AND sre.status = 'completed'
),
longest_rides AS (
	SELECT *,
		ROW_NUMBER() OVER (ORDER BY  duration_min DESC) AS longest
	FROM all_rides
)

SELECT 
	city_name,
	distance_km,
	fare,
	rating
FROM longest_rides
WHERE longest <= 5;

