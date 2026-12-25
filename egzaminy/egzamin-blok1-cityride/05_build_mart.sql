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











