-- Zadanie 4.1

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

-- Zadanie 4.2

CREATE TABLE staging.rides_enriched AS (
	SELECT 
		src.ride_id,
		src.ride_date,
		src.ride_month,
		rc.city_name,
		rd.car_class, 
		src.payment_method,
		src.status,
		src.distance_km,
		src.fare,
		rra.rating
	FROM staging.rides_clean AS src
	JOIN raw.cities AS rc ON rc.city_id = src.city_id
	JOIN raw.drivers AS rd ON rd.driver_id = src.driver_id
	JOIN raw.riders AS rri ON rri.rider_id = src.rider_id
	LEFT JOIN raw.ratings AS rra ON rra.ride_id = src.ride_id
	ORDER BY src.ride_id ASC
);







