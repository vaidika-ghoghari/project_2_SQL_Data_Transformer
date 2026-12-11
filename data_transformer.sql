CREATE DATABASE IF NOT EXISTS project2;

use project2;

--create customer table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    registration_date DATE
);

--create orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

--create employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    salary DECIMAL(10, 2) NOT NULL
);

--customer data
INSERT INTO customers (customer_id, first_name, last_name, email, registration_date) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '2022-03-05'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '2021-11-02');

--orders data
INSERT INTO orders (order_id, customer_id, order_date, total_amount) VALUES
(101, 1, '2023-07-01', 1500.50),
(102, 2, '2023-07-03', 2000.75);

--employees data
INSERT INTO employees (employee_id, first_name, last_name, department, hire_date, salary) VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


select * from customers;

select * from orders;   

select * from employees;

-- inner join customers and orders
select c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.total_amount
from customers c
inner join orders o on c.customer_id = o.customer_id;


--left join customers and orders
select c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.total_amount
from customers c    
left join orders o on c.customer_id = o.customer_id;


--right join orders and customers
select c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, o.total_amount
from orders o
right join customers c on o.customer_id = c.customer_id;


--full outter join customers and orders
-- FULL OUTER JOIN customers and orders

SELECT c.customer_id,c.first_name,c.last_name, o.order_id,o.order_date,o.total_amount
FROM customers c
LEFT JOIN orders o 
ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id,c.first_name, c.last_name,o.order_id, o.order_date,o.total_amount
FROM customers c
RIGHT JOIN orders o 
ON c.customer_id = o.customer_id;

--subquery to find customers who have placed orders worth more than the average amount
select c.customer_id, c.first_name, c.last_name, o.order_id, o.total_amount
from customers c
inner join orders o on c.customer_id = o.customer_id
where o.total_amount > (select avg(total_amount) from orders);


--subquery to find employees who earn more than the average salary
select employee_id, first_name, last_name, department, salary
from employees
where salary > (select avg(salary) from employees);

--extract year and month from order_date
SELECT order_id, order_date, 
YEAR(order_date) AS order_year,
MONTH(order_date) AS order_month
FROM orders;

--calculate the difference in days between two dates(order_date and current date)
SELECT order_id, order_date, CURDATE() AS currentdate,
DATEDIFF(CURDATE(), order_date) AS days_difference
FROM orders;


--format the order_date to a specific format (e.g., 'DD-MM-YYYY')
SELECT order_id,order_date, DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_order_date
FROM orders;


--concatenate first_name and last_name to create a full name for customers
SELECT customer_id, first_name, last_name, CONCAT(first_name, ' ', last_name) AS full_name
FROM customers;


--replace part of a string (eg, replace 'jhon' with 'johnathan')
SELECT customer_id,first_name,last_name,
REPLACE(first_name, 'John', 'Johnathan') AS replaced_first_name
FROM customers;


--convert the first_name to uppercase and last_name to lowercase
SELECT customer_id, first_name, last_name,
UPPER(first_name) AS uppercase_first_name,
LOWER(last_name) AS lowercase_last_name
FROM customers;


--rank orders based on total_amount using window functions
SELECT order_id, customer_id, total_amount, 
RANK() OVER (ORDER BY total_amount DESC) AS order_rank
FROM orders;

--assign a discount based on total_amount using CASE statement
select c.customer_id, c.first_name, c.last_name, o.order_id, o.total_amount,
case when o.total_amount > 1000 then 0.1
     when o.total_amount > 500 then 0.05
     else 0 end as discount
from customers c
inner join orders o on c.customer_id = o.customer_id;   


--categorize employees based on salary using CASE statement
select employee_id, first_name, last_name, salary,
case when salary > 60000 then 'High'
     when salary > 50000 then 'Medium'
     else 'Low' end as salary_category
from employees;