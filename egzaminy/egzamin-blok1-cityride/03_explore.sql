-- Zadanie 1

SELECT 'cities' AS nazwa_tabeli, COUNT(*) AS liczba_wierszy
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
FROM raw.ratings

-- Zadanie 2

SELECT status, COUNT(*) AS wartsoc
FROM raw.rides
GROUP BY status

-- Zadanie 3

SELECT
	MIN(request_time) AS najstarszy_przejazd,
	MAX(request_time) AS najnowszy_przejazd
FROM raw.rides


-- Zadanie 4

SELECT COUNT(*) AS brak_kwoty
FROM raw.rides
WHERE fare IS NULL

SELECT COUNT(*) AS brak_kwoty
FROM raw.rides
WHERE fare IS NULL AND status = 'completed'



