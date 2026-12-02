
/*

Question 5: Use HR schema: 

1- From `payments` table, return the total purchase amount. 

2- From `customers` table, write a query to retrieve the number of
    customers in each city, sorted in descending order. 

3- Get the highest payment made. 

4- List the payment dates made in the year 2005 

5- Display all employees whose names start with 'A'. 

6- Show the number of different job titles in the company.

*/

-- Note: I don't have hr scheme.

-- 1
SELECT SUM(purchase) FROM payments;

-- 2
SELECT city, COUNT(id) AS nu_of_customer FROM customers GROUP BY city ORDER BY nu_of_customer DESC;

-- 3
SELECT purchase FROM payments ORDER BY purchase DESC LIMIT 1;

-- 4
SELECT purchase, date FROM payments WHERE date LIKE '%2005';

-- 5
SELECT name FROM employees WHERE name LIKE 'A%';

-- 6
SELECT COUNT(job_titles) FROM (
    SELECT DISTINCT job_titles FROM employees
) AS job_titles;

SELECT COUNT(DISTINCT job_titles) FROM employees;






