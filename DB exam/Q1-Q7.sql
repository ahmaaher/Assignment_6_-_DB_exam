
/*
    1- Assume you have a table named 'sales' with the following columns:  
        (sale_id, product_id, amount, sale_date) 
        Write an SQL query to calculate the total sales for each product.
*/
SELECT product_id, SUM(amount) FROM sales GROUP BY product_id;
-- ====================================================================================
/*
    2- Assume you have two tables:  
        1. Orders table with the following columns: (order_id, customer_id, order_date) 
        2. Customer table with the following columns: (customer_id, customer_name)
    Write an SQL query to display the customer name along with their order dates. 
*/
SELECT customer_name, order_date FROM customer AS c
JOIN orders AS o ON c.customer_id = o.customer_id;
-- ====================================================================================
/*
    3- Assume you have a table called 'employees' with the following columns:  - employee_id, name, salary  
        Write an SQL query to display employee names whose salary is greater than the average 
        salary.
*/
SELECT name, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
-- ====================================================================================
/*
    4- Assume you have a table called 'employees' with the following columns:
        - employee_id, name, department_id, salary  
        Write an SQL query to display department names that have more than 3 employees and 
        an average salary greater than 5000.    
*/
SELECT e.department_id, d.department_name, AVG(e.salary), COUNT(e.employee_id)
FROM employees AS e JOIN departments AS d ON e.department_id = d.department_id
GROUP BY e.department_id HAVING AVG(e.salary) > 5000 AND COUNT(e.employee_id) > 3;
-- ====================================================================================
/*
    5- Assume you have two tables:  
        1. Orders table with the following columns: (order_id, customer_id) 
        2. Customer table with the following columns (customer_id, customer_name) 
    Write an SQL query to display customer names with their order IDs, including 
    customers who have no orders.
*/
SELECT customer_name, order_id FROM customer AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id;
-- ====================================================================================
/*
    6- You have three tables: 
        1- employees with columns: - employee_id (INT) - name (VARCHAR) - department_id (INT) 
        2- departments with columns: - department_id (INT) - department_name (VARCHAR) 
        3- Salaries with columns: - employee_id (INT) - salary (DECIMAL)
    Write a query to get the name of employees, their department name, and their salary.
*/
SELECT e.name, d.department_name, s.salary FROM employees AS e
JOIN departments AS d ON e.department_id = d.department_id
JOIN salaries AS s ON e.employee_id = s.employee_id;
-- ====================================================================================
/*

    7- Create a Table for "Employees" and Insert Data 
        You need to create a table called employees with the following columns:
            - employee_id (INT, Primary Key, Auto Increment)
            - name (VARCHAR(100), Not Null)
            - email (VARCHAR(100), Unique, Not Null)
            - salary (DECIMAL(10, 2), Not Null)
            - hire_date (DATE, Not Null)
        Then, write a PHP script to insert data into the employees table.

    Will use school_system database of the first example in the PDF.

*/

CREATE DATABASE IF NOT EXISTS school_system;
USE school_system;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL
)




