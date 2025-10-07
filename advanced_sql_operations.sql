-- ===============================================
-- MySQL Database Report 2 - Advanced SQL Operations
-- Question 3: Views, Functions, Procedures, Triggers
-- ===============================================

USE sakila_mini;

-- ===============================================
-- Question 3: Advanced SQL Operations (4pts each)
-- ===============================================

-- 3.1) Create a view for store revenue
CREATE VIEW store_revenue AS
SELECT r.store_id, SUM(p.amount) as total_revenue
FROM rental r
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY r.store_id;

-- Example query using the view:
SELECT * FROM store_revenue ORDER BY total_revenue DESC;

-- 3.2) Create a view for film with categories
CREATE VIEW film_categories AS
SELECT film_id, title, category, rental_rate, rating, release_year
FROM film;

-- Example query using the view:
SELECT * FROM film_categories WHERE category = 'Action';

-- 3.3) Define a function that calculates late fees
DELIMITER $$
CREATE FUNCTION calculate_late_fee(rental_date DATETIME, return_date DATETIME, daily_rate DECIMAL(5,2))
RETURNS DECIMAL(5,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE days_late INT;
    DECLARE late_fee DECIMAL(5,2);
    
    IF return_date IS NULL THEN
        SET days_late = DATEDIFF(NOW(), rental_date) - 3; -- Assuming 3 day rental period
    ELSE
        SET days_late = DATEDIFF(return_date, rental_date) - 3;
    END IF;
    
    IF days_late > 0 THEN
        SET late_fee = days_late * daily_rate;
    ELSE
        SET late_fee = 0;
    END IF;
    
    RETURN late_fee;
END $$
DELIMITER ;

-- Example query calling the function:
SELECT rental_id, rental_date, return_date, 
       calculate_late_fee(rental_date, return_date, 1.50) as late_fee
FROM rental;

-- 3.4) Define a procedure that lists rentals per each customer
DELIMITER $$
CREATE PROCEDURE get_rentals_per_customer()
BEGIN
    SELECT c.customer_id, c.first_name, c.last_name, 
           COUNT(r.rental_id) as total_rentals,
           SUM(p.amount) as total_payments
    FROM customer c
    LEFT JOIN rental r ON c.customer_id = r.customer_id
    LEFT JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY c.customer_id, c.first_name, c.last_name
    ORDER BY total_rentals DESC;
END $$
DELIMITER ;

-- Example query calling the procedure:
CALL get_rentals_per_customer();

-- 3.5 (Extra 4 pts): Trigger for rental return date validation
-- Note: This trigger is already included in the sakila-mini-schema.sql file
-- The trigger 'trg_rental_return_check' ensures return_date >= rental_date

-- 3.6 (Extra 4 pts): Function that returns total payments for a customer
DELIMITER $$
CREATE FUNCTION get_customer_total_payments(customer_id_param INT)
RETURNS DECIMAL(8,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE total_payments DECIMAL(8,2) DEFAULT 0;
    
    SELECT COALESCE(SUM(p.amount), 0) INTO total_payments
    FROM rental r
    JOIN payment p ON r.rental_id = p.rental_id
    WHERE r.customer_id = customer_id_param;
    
    RETURN total_payments;
END $$
DELIMITER ;

-- Example query calling the function:
SELECT customer_id, first_name, last_name, 
       get_customer_total_payments(customer_id) as total_payments
FROM customer
ORDER BY total_payments DESC;
