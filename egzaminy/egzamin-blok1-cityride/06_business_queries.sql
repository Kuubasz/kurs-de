-- 6.1

SELECT *
FROM mart.driver_leaderboard
WHERE rank_in_city <= 3;

-- 6.2

SELECT *
FROM mart.monthly_kpis
WHERE cancellation_rate_pct = (SELECT MAX(cancellation_rate_pct) FROM mart.monthly_kpis);

