USE sakila;
 
-- 1. 
SELECT COUNT(DISTINCT last_name) FROM actor;
 
-- 2. 
SELECT COUNT(DISTINCT language_id) FROM film;
 
-- 3.
SELECT COUNT(film_id) FROM film
WHERE rating = "PG-13";
 
-- 4.
SELECT title, length FROM film
WHERE release_year = 2006
ORDER BY length DESC
LIMIT 10;
 
-- 5. 
SELECT DATEDIFF(NOW(), MIN(rental_date)) FROM rental;
 
-- 6. 
SELECT rental_id, rental_date,
		MONTH(rental_date) AS mes,
		DAYOFWEEK(rental_date) AS dia_semana
FROM rental
LIMIT 20;
 
-- 7. 
SELECT rental_id, rental_date,
		CASE 
			WHEN DAYOFWEEK(rental_date) = 6 OR DAYOFWEEK(rental_date) = 7  THEN "weekend"
            ELSE "workday"
		END AS day_type
FROM rental;
 
-- 8. 
SELECT COUNT(*) AS alquileres_ultimo_mes FROM rental
WHERE MONTH(rental_date) = (
	SELECT MONTH(MAX(rental_date)) FROM rental
)
AND YEAR(rental_date) = (
	SELECT YEAR(MAX(rental_date)) FROM rental
);
 
-- 9.
SELECT c.name, COUNT(fc.film_id)
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name;
 
-- 10.
SELECT customer_id, SUM(amount) AS total FROM payment
GROUP BY customer_id;
 
-- 11. 
SELECT release_year, COUNT(*) AS total FROM film
GROUP BY release_year;
 
-- 12. 
SELECT film_id, COUNT(actor_id) AS total FROM film_actor
GROUP BY film_id;
 
-- 13. 
SELECT s.store_id, AVG(p.amount) AS promedio
FROM payment p
	JOIN staff st ON p.staff_id = st.staff_id
	JOIN store s ON st.store_id = s.store_id
GROUP BY s.store_id;
 
-- 14.
SELECT c.name, COUNT(fc.film_id) AS total
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name
HAVING COUNT(fc.film_id) > 10;
 
-- 15. 
SELECT customer_id, COUNT(*) AS total FROM payment
GROUP BY customer_id
HAVING COUNT(*) > 5;
 
-- 16. 
SELECT 
	YEAR(payment_date) AS aÑo, 
	AVG(amount) AS promedio
FROM payment
GROUP BY YEAR(payment_date)
HAVING AVG(amount) > 20;
 
-- 17. 
SELECT film_id, COUNT(actor_id) AS total FROM film_actor
GROUP BY film_id
HAVING COUNT(actor_id) > 3;
 
-- 18. 
SELECT DISTINCT rating FROM film;
 
-- 19. 
SELECT DISTINCT release_year FROM film;
 
-- 20.
SELECT * FROM film
WHERE title LIKE "%ARMAGEDDON%";
 
-- 21. 
SELECT * FROM film
WHERE title LIKE "%APOLLO%";
 
-- 22. 
SELECT * FROM film
WHERE title LIKE "%APOLLO";
 
-- 23. 
SELECT * FROM film
WHERE title LIKE "%DATE%";
 
-- 24. 
SELECT title, LENGTH(title) FROM film
ORDER BY LENGTH(title) DESC
LIMIT 10;
 
-- 25. 
SELECT title, length FROM film
ORDER BY length DESC
LIMIT 10;
 
-- 26. 
SELECT COUNT(*) FROM film
WHERE special_features LIKE '%Behind the Scenes%';
 
-- 27. 
SELECT title, release_year FROM film
ORDER BY release_year, title;

