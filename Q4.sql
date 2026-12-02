
/*

Question 4: (Aggregate Functions + GROUP BY) 
You have a table named `Orders` with the following columns:
    - id - customer_name - order_date - total_price 
Write an SQL query that displays each customer's name along with the total amount they 
paid in orders.

*/

SELECT customer_name, SUM(total_price) FROM orders GROUP BY customer_name;