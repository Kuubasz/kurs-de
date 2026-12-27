--  1

SELECT 'cities' AS tabel_name, COUNT(*) AS rows_amount
FROM raw.cities
UNION ALL
SELECT 'drivers' ,COUNT(*)
FROM raw.drivers
UNION ALL
SELECT 'riders' ,COUNT(*)
FROM raw.riders
UNION ALL
SELECT 'rides' ,COUNT(*)
FROM raw.rides
UNION ALL
SELECT 'ratings',COUNT(*)
FROM raw.ratings;

-- 2

SELECT status, COUNT(*) AS value
FROM raw.rides
GROUP BY status;

--  3

SELECT
	MIN(request_time) AS oldest_ride,
	MAX(request_time) AS latest_ride
FROM raw.rides;


--  4

SELECT COUNT(*) AS no_amount
FROM raw.rides
WHERE fare IS NULL;

SELECT COUNT(*) AS no_amount
FROM raw.rides
WHERE fare IS NULL AND status = 'completed';



