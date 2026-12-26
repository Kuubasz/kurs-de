CREATE TABLE mart.monthly_kpis AS (
	WITH monthly_business_info AS (
		SELECT 
			ride_month,
			COUNT(*) AS rides_requested,
			COUNT(*) FILTER (WHERE status = 'completed') AS rides_completed,
			ROUND(SUM(CASE WHEN status IN ('cancelled', 'no_driver') THEN 1 ELSE 0 END)::numeric / COUNT(*) * 100, 1) AS cancellation_rate_pct,
			COALESCE(SUM(fare) FILTER (WHERE status = 'completed'), null) AS revenue
		FROM staging.rides_clean
		GROUP BY ride_month	
	)
	SELECT *,
		revenue - LAG(revenue) OVER (ORDER BY ride_month ASC) AS revenue_mom_change,
		SUM(revenue) OVER (ORDER BY ride_month ASC) AS revenue_running_total
	FROM monthly_business_info
	ORDER BY ride_month ASC
);


CREATE TABLE mart.driver_leaderboard AS (
WITH driver_leaderboard AS (
	SELECT 
		src.driver_id,
		rc.city_name,
		COUNT(*)  AS completed_rides,
		SUM(fare)  AS total_earnings,
		ROUND(COALESCE(AVG(rating), 0), 2) AS avg_rating
	FROM staging.rides_clean src
	JOIN raw.drivers AS rd ON rd.driver_id = src.driver_id
	JOIN raw.cities AS  rc  ON rc.city_id = rd.city_id
	LEFT JOIN raw.ratings AS rr ON rr.ride_id = src.ride_id
	WHERE src.status = 'completed'
	GROUP BY src.driver_id, rc.city_name
)

SELECT *,
	RANK() OVER (PARTITION BY city_name ORDER BY total_earnings DESC) AS rank_in_city
FROM driver_leaderboard 
ORDER BY driver_id ASC
);










