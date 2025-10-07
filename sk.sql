SELECT customer_id, first_name, last_name, 
       get_customer_total_payments(customer_id) as total_payments
FROM customer
ORDER BY total_payments DESC;
