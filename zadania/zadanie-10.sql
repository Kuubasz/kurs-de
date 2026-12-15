-- Zadania powtórkowe — Lekcja 10
-- Zadanie 1

SELECT c.first_name, c.last_name, c.city,
	SUM(oi.quantity * oi.unit_price) AS wartosc
FROM order_items oi
JOIN orders o USING(order_id)
JOIN customers c USING(customer_id)
WHERE o.status <> 'anulowane'
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY wartosc DESC
LIMIT 10;