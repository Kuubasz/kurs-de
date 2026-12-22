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

-- Zadanie 2
WITH przychod_na_kategorie AS (
	SELECT 
		ca.category_id,
		ca.name,
		SUM(oi.quantity * oi.unit_price) AS przychod
	FROM order_items oi
	JOIN orders o USING(order_id)
	JOIN products p USING(product_id)
	JOIN categories ca USING(category_id)
	WHERE o.status <> 'anulowane'
	GROUP BY ca.name, ca.category_id
),
przychod_sklep AS (
	SELECT 
		SUM(przychod) AS laczny -- laczny przychod tez jest bez zamowien anulowane
	FROM przychod_na_kategorie 
)

SELECT ca.name, 
	COALESCE(przychod, 0) AS przychod,
	ROUND(COALESCE(przychod, 0) / (SELECT laczny FROM przychod_sklep) * 100, 2)
FROM categories ca
LEFT JOIN przychod_na_kategorie pnk ON pnk.category_id = ca.category_id
ORDER BY przychod DESC;

-- Zadanie 3
WITH wartosc_zamowienia AS (
	SELECT c.region, o.order_id, SUM(oi.quantity * oi.unit_price) AS wartosc
	FROM order_items oi
	JOIN orders o USING(order_id)
	JOIN customers c USING(customer_id)
	WHERE o.status <> 'anulowane'
	GROUP BY c.region, o.order_id
)

SELECT 
	region,
	COUNT(*) AS liczba_zamowien,
	ROUND(AVG(wartosc),2) AS srednia,
	MIN(wartosc) AS najnizsza,
	MAX(wartosc) AS najwyzsza
FROM wartosc_zamowienia
GROUP BY region
ORDER BY srednia DESC

-- Zadanie 4

WITH klienci_wydatki AS (
	SELECT c.first_name, c.last_name, c.region,
		SUM(oi.quantity * oi.unit_price) AS wydatek
	FROM order_items oi
	JOIN orders o USING(order_id)
	JOIN customers c USING(customer_id)
	WHERE o.status <> 'anulowane'
	GROUP BY c.customer_id, c.region,c.first_name, c.last_name
),

srednia_wojewodztwa AS (
		SELECT *,
		AVG(wydatek) OVER (PARTITION BY region) AS srednia
		FROM klienci_wydatki
)

SELECT first_name, last_name, region, wydatek, ROUND(srednia, 2) AS srednia
FROM srednia_wojewodztwa
WHERE wydatek > srednia;

-- Zadanie 5

WITH przychod_roczny AS (
	SELECT 
		DATE_TRUNC('month', o.order_date) AS miesiac,
		EXTRACT(YEAR FROM o.order_date) AS rok,
		SUM(oi.quantity * oi.unit_price) AS przychod
	FROM order_items oi
	JOIN orders o USING(order_id)
	WHERE o.status <> 'anulowane'
	GROUP BY miesiac, rok
)

SELECT 
	miesiac,
	przychod,
	SUM(przychod) OVER (PARTITION BY rok ORDER BY miesiac ASC) AS narastajaco
FROM przychod_roczny
WHERE rok = 2025 
ORDER BY miesiac ASC;

-- Zadanie 6
WITH zamowienia_klienta AS (
	SELECT 
		c.first_name, c.last_name, o.order_date, c.customer_id,
		SUM(oi.quantity * oi.unit_price) AS cena
	FROM orders o
	JOIN order_items oi USING(order_id)
	JOIN customers c USING(customer_id)
	GROUP BY o.order_id, c.first_name, c.last_name, o.order_date, c.customer_id
	
),

pierwsze_zamowienie AS (
	SELECT *,
		ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date ASC) AS ranga
	FROM zamowienia_klienta
)

SELECT first_name, last_name, order_date, cena
FROM pierwsze_zamowienie
WHERE ranga = 1

-- Zadanie 7

SELECT 
	c.first_name, c.last_name, c.city,
	COUNT(DISTINCT DATE_TRUNC('month', o.order_date)) AS liczba_miesiecy
FROM orders o
JOIN customers c USING(customer_id)
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
HAVING COUNT(DISTINCT DATE_TRUNC('month', o.order_date)) >= 3
ORDER BY liczba_miesiecy DESC;

-- Zadanie 8


WITH zamowienia_wojewodztwa AS (
	SELECT 	
		AVG(shipped_date - order_date) AS sredni_czas_realizacji,
		region,
		COUNT(*) AS liczba_zamowien
	FROM orders o
	JOIN customers c USING(customer_id)
	WHERE o.status = 'wyslane' AND o.shipped_date IS NOT NULL
	GROUP BY c.region
)

SELECT region AS wojewodztwo, liczba_zamowien, 
	ROUND(sredni_czas_realizacji, 2) AS sredni_czas_realizacji
FROM zamowienia_wojewodztwa
ORDER BY sredni_czas_realizacji DESC;


-- Zadanie 9

WITH przychod_produtkow AS (
	SELECT ca.name AS kategoria,
		p.name AS produkt,
		SUM(oi.quantity * oi.unit_price) AS przychod
	FROM order_items oi
	JOIN orders o USING(order_id)
	JOIN products p USING(product_id)
	JOIN categories ca USING(category_id)
	WHERE o.status <> 'anulowane'
	GROUP BY product_id, ca.name, p.name
),

najwyzszy_przychod_kategoria AS (
	SELECT 
		produkt,
		przychod,
		kategoria,
		ROW_NUMBER() OVER (PARTITION BY kategoria ORDER BY przychod DESC) AS ranking
	FROM przychod_produtkow
)

SELECT kategoria, ranking, produkt, przychod
FROM najwyzszy_przychod_kategoria
WHERE ranking BETWEEN 1 AND 3;

-- Zadanie 10

SELECT 
	DATE_TRUNC('month', registered_at) AS miesiac,
	COUNT(*) AS liczba_nowych_klientow
FROM customers
WHERE EXTRACT(YEAR FROM registered_at) = 2024
GROUP BY miesiac
ORDER BY miesiac ASC;


-- Zadanie 11

WITH klienci_w_wojewodztwie AS (
	SELECT region,
	COUNT(*) AS liczba_klientow,
	SUM(CASE WHEN phone IS NULL THEN 1 ELSE 0 END) AS liczba_klientow_bez_telefonu
	FROM customers
	GROUP BY region
	HAVING SUM(CASE WHEN phone IS NULL THEN 1 ELSE 0 END) >= 1  
)

SELECT region, liczba_klientow, liczba_klientow_bez_telefonu,
	ROUND((liczba_klientow_bez_telefonu::NUMERIC / liczba_klientow) * 100, 2) AS procentowo
FROM klienci_w_wojewodztwie
ORDER BY procentowo DESC;

-- Zadanie 12
WITH wartosc_zamowienia AS (
	SELECT 
		SUM(oi.quantity * oi.unit_price) AS srednia
	FROM orders o
	JOIN order_items oi USING(order_id)
	WHERE o.status <> 'anulowane'
	GROUP BY o.order_id
),
srednia_wartosc_zamowienia AS (
	SELECT AVG(srednia) AS ogolna_srednia
	FROM wartosc_zamowienia
)


SELECT COUNT(*), ROUND(SUM(srednia), 2)
FROM wartosc_zamowienia
WHERE srednia > (SELECT ogolna_srednia FROM srednia_wartosc_zamowienia);

-- Zadanie 13

WITH przychod_rok AS (
	SELECT 
		EXTRACT(YEAR FROM o.order_date) AS rok,
		DATE_TRUNC('month', o.order_date) AS miesiac,
		SUM(oi.quantity * oi.unit_price) AS przychod
	FROM order_items oi
	JOIN orders o USING(order_id)
	WHERE o.status <> 'anulowane'
	GROUP BY rok, miesiac
),
miesiac_z_najwyzszym_przychodem AS (
	SELECT *,
		ROW_NUMBER() OVER (PARTITION BY rok ORDER BY przychod DESC) AS ranking
	FROM przychod_rok
)

SELECT rok, miesiac, przychod
FROM miesiac_z_najwyzszym_przychodem
WHERE ranking = 1;










