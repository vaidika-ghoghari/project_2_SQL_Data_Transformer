# Project 2 – SQL Data Transformer


## 📌 Project Overview
A MySQL project demonstrating database management, SQL Joins, Subqueries, Date Functions, String Functions, Window Functions, and Conditional Statements.

This project is designed to demonstrate practical knowledge of **MySQL and SQL queries** using a relational database. It focuses on database creation, table relationships, data manipulation, and advanced SQL operations.

The project uses three related tables — `customers`, `orders`, and `employees` — to perform different types of SQL queries and analyze the stored data.

It covers essential SQL concepts such as Joins, Subqueries, Aggregate Functions, Date Functions, String Functions, Window Functions, and CASE Statements.

## 🎯 Project Objectives

- Understand relational database management using MySQL.
- Create databases and tables with appropriate constraints.
- Establish relationships between tables using Foreign Keys.
- Retrieve and combine data using different JOIN operations.
- Perform data analysis using subqueries and aggregate functions.
- Work with date and string functions.
- Apply ranking and conditional logic using advanced SQL features.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Tool:** MySQL Command Line Client / MySQL Workbench

## 🗄️ Database Structure

**Database Name:** `project2`

The project contains three tables:

### 1. Customers Table

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Primary Key |
| first_name | VARCHAR(50) | Customer's first name |
| last_name | VARCHAR(50) | Customer's last name |
| email | VARCHAR(100) | Customer's email |
| registration_date | DATE | Registration date |

### 2. Orders Table

Stores customer order details.

| Column | Data Type | Description |
|---|---|---|
| order_id | INT | Primary Key |
| customer_id | INT | Foreign Key |
| order_date | DATE | Order date |
| total_amount | DECIMAL(10,2) | Total order amount |

### 3. Employees Table

Stores employee information.

| Column | Data Type | Description |
|---|---|---|
| employee_id | INT | Primary Key |
| first_name | VARCHAR(50) | Employee's first name |
| last_name | VARCHAR(50) | Employee's last name |
| department | VARCHAR(100) | Department name |
| hire_date | DATE | Employee hiring date |
| salary | DECIMAL(10,2) | Employee salary |

## 📚 SQL Concepts Covered

### 1. Database and Table Creation
- CREATE DATABASE
- USE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL Constraint

### 2. Data Insertion and Retrieval
- INSERT INTO
- SELECT *
- Retrieving records from multiple tables

### 3. SQL Joins
- INNER JOIN – Retrieves matching records from both tables.
- LEFT JOIN – Retrieves all records from the left table and matching records from the right table.
- RIGHT JOIN – Retrieves all records from the right table and matching records from the left table.
- FULL OUTER JOIN – Simulated using LEFT JOIN, RIGHT JOIN, and UNION in MySQL.

### 4. Subqueries
- Find customers whose order amount is greater than the average order amount.
- Find employees earning more than the average salary.

### 5. Date Functions
- YEAR() – Extracts the year from a date.
- MONTH() – Extracts the month from a date.
- CURDATE() – Returns the current date.
- DATEDIFF() – Calculates the difference between two dates.
- DATE_FORMAT() – Formats dates into a specified format.

### 6. String Functions
- CONCAT() – Combines first and last names.
- REPLACE() – Replaces a specific part of a string.
- UPPER() – Converts text into uppercase.
- LOWER() – Converts text into lowercase.

### 7. Window Functions
- RANK() – Ranks orders based on their total amount in descending order.

### 8. CASE Statements
- Assign discounts based on order amounts.
- Categorize employees based on their salary.

## 📂 Project Files

```text
project_2_SQL_Data_Transformer/
│
├── README.md
└── project2.sql

```

## ⚙️ How to Run the Project

1. Install MySQL on your system.
2. Open MySQL Command Line Client or MySQL Workbench.
3. Create a new SQL file named `project2.sql`.
4. Copy the project SQL queries into the file.
5. Execute the SQL script.

The database `project2` and its tables will be created automatically, and the sample records will be inserted.

## 💡 Key Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational databases.
- Understanding primary key and foreign key relationships.
- Combining records using different JOIN operations.
- Writing nested queries using subqueries.
- Applying built-in MySQL date and string functions.
- Using window functions for ranking.
- Implementing business logic with CASE statements.
- Analyzing customer orders and employee salary information.

## 👩‍💻 Author

**Vaidika Ghoghari**

BCA Graduate | IT Professional

- GitHub: [vaidika-ghoghari](https://github.com/vaidika-ghoghari)
- LinkedIn: [Vaidika Ghoghari](https://www.linkedin.com/in/vaidika-ghoghari-2196a534a/)

---

⭐ If you find this project useful, feel free to explore the SQL queries and learn from them.
