-- ===============================================
-- MySQL Database Report 2 - Sakila Mini Queries
-- Run these queries in MySQL Workbench or command line
-- ===============================================

-- Question 1: Database Setup and Table Contents
-- ===============================================

-- 1.1) First, run the sakila-mini-schema.sql file to create the database
-- (Do this via MySQL Workbench: Server → Data Import → Import from Disk)

-- 1.2) Show contents of each table
USE sakila_mini;

-- Show all films
SELECT * FROM film;

-- Show all stores  
SELECT * FROM store;

-- Show all staff
SELECT * FROM staff;

-- Show all customers
SELECT * FROM customer;

-- Show all rentals
SELECT * FROM rental;

-- Show all payments
SELECT * FROM payment;

-- ===============================================
-- Question 2: SQL Queries (2pts each)
-- ===============================================

-- Query 1: Show film titles released after 2010 with PG-13
SELECT title, release_year, rating
FROM film 
WHERE release_year > 2010 AND rating = 'PG-13';

-- Query 2: Show active customers whose last name starts with "S"
SELECT customer_id, first_name, last_name, email
FROM customer 
WHERE active = 1 AND last_name LIKE 'S%';

-- Query 3: Show the number of customers per store
SELECT store_id, COUNT(*) as customer_count
FROM customer 
GROUP BY store_id;

-- Query 4: For each staff_id, show the number of rentals handled
SELECT staff_id, COUNT(*) as rental_count
FROM rental 
GROUP BY staff_id;

-- Query 5: For each store_id, show the total revenue by the store
SELECT r.store_id, SUM(p.amount) as total_revenue
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY r.store_id;

-- Query 6: Show customers who never rented
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.customer_id IS NULL;

-- Query 7: For each category, show its average rental rate
SELECT category, AVG(rental_rate) as avg_rental_rate
FROM film 
GROUP BY category;

-- Query 8: Show films above overall average rental rate
SELECT film_id, title, rental_rate
FROM film 
WHERE rental_rate > (SELECT AVG(rental_rate) FROM film);

-- Query 9: Show all films with rental rate and length
SELECT film_id, title, rental_rate, length
FROM film;

-- Query 10: Show customers from USA
SELECT customer_id, first_name, last_name, city
FROM customer 
WHERE country = 'USA';

-- Query 11: Show all staff and their store_id
SELECT staff_id, first_name, last_name, store_id
FROM staff;

-- Query 12: For each language, show the count of films
SELECT language, COUNT(*) as film_count
FROM film 
GROUP BY language;

-- Query 13 (Extra 2 pts): Top 5 films by rental count
SELECT f.film_id, f.title, COUNT(r.rental_id) as rental_count
FROM film f
LEFT JOIN rental r ON f.film_id = r.film_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 5;

-- Query 14 (Extra 2 pts): Frequent renters with (≥ 1 rentals)
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) as rental_count
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING rental_count >= 1
ORDER BY rental_count DESC;
