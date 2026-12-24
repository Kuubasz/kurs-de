CREATE TABLE staging.rides_clean AS (

WITH usuwanie_duplikatow AS (
		SELECT *,
			ROW_NUMBER() OVER (PARTITION BY rider_id, driver_id, request_time ORDER BY ride_id ASC) AS ranga
		FROM raw.rides
)

SELECT 
	ride_id, 
	rider_id, 
	driver_id, 
	city_id, 
	request_time, 
	pickup_time,
	dropoff_time,
	distance_km, 
	fare, 
	status, 
	payment_method, 
	request_time::DATE AS ride_date,
	DATE_TRUNC('month', request_time)::DATE as ride_month,
	ROUND(EXTRACT(EPOCH FROM (dropoff_time - pickup_time) / 60), 2) AS duration_min
FROM usuwanie_duplikatow 
WHERE ranga = 1
);







