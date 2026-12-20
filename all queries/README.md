# SQL Master Course – Complete SQL Query Library

A structured and practical SQL learning resource designed to help beginners and aspiring data analysts develop strong SQL skills using MySQL.

This repository contains topic-wise SQL scripts organized into nine modules, covering database fundamentals, SQL queries, data manipulation, database design, joins, functions, advanced SQL concepts, database programming, and real-world analytics.

## Technology Stack

- Database: MySQL
- Recommended Version: MySQL 8.4 LTS
- SQL Editor: MySQL Workbench
- File Format: SQL (.sql)

## Course Structure

### 01. Fundamentals
Introduction to databases, SQL environment setup, database creation, and table creation.

Topics:
- Introduction to Databases and SQL
- Database Environment Setup
- Creating Databases
- Creating Tables
- Basic Database Commands

Folder: `01_Fundamentals`

### 02. SQL Basics
Learn how to retrieve, filter, sort, and modify records.

Topics:
- SELECT Statements
- SELECT DISTINCT
- Column Aliases
- WHERE Clause
- AND, OR, NOT Operators
- IN, BETWEEN, LIKE
- ORDER BY
- LIMIT
- INSERT
- UPDATE
- DELETE

Folder: `02_SQL_Basics`

### 03. Aggregation
Learn how to summarize and analyze data using aggregate functions.

Topics:
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING
- Conditional Aggregation
- COUNT DISTINCT

Folder: `03_Aggregation`

### 04. Database Design
Understand how to create and manage relational database structures.

Topics:
- SQL Data Types
- CREATE TABLE
- ALTER TABLE
- DROP TABLE
- TRUNCATE TABLE
- Primary Key
- Foreign Key
- UNIQUE Constraint
- NOT NULL Constraint
- DEFAULT Constraint
- CHECK Constraint
- Database Normalization
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

Folder: `04_Database_Design`

### 05. Joins and Subqueries
Learn how to retrieve related information from multiple tables.

Topics:
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- SELF JOIN
- CROSS JOIN
- Subqueries
- Nested Queries
- Correlated Subqueries
- EXISTS
- NOT EXISTS
- UNION
- UNION ALL

Folder: `05_Joins_Subqueries`

### 06. SQL Functions
Learn how to manipulate text, numerical values, dates, and NULL values.

Topics:

String Functions:
- CONCAT()
- UPPER()
- LOWER()
- LENGTH()
- CHAR_LENGTH()
- SUBSTRING()
- TRIM()
- REPLACE()

Numeric Functions:
- ROUND()
- CEIL()
- FLOOR()
- ABS()
- MOD()

Date Functions:
- CURRENT_DATE()
- CURRENT_TIME()
- NOW()
- YEAR()
- MONTH()
- DAY()
- DATEDIFF()
- DATE_ADD()
- DATE_SUB()

NULL Handling:
- IS NULL
- IS NOT NULL
- IFNULL()
- COALESCE()
- NULLIF()

Conditional Expressions:
- CASE WHEN
- THEN
- ELSE
- END

Folder: `06_SQL_Functions`

### 07. Advanced SQL
Explore advanced querying techniques and database performance concepts.

Topics:
- Common Table Expressions (CTE)
- WITH Clause
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG()
- LEAD()
- Running Totals
- Window Functions
- Views
- Indexes
- Query Performance
- Transactions
- COMMIT
- ROLLBACK
- SAVEPOINT

Folder: `07_Advanced_SQL`

### 08. Database Programmability
Learn how to create reusable SQL programs and automate database operations.

Topics:
- Stored Procedures
- Input Parameters
- User-Defined Functions
- Triggers
- BEFORE and AFTER Triggers
- Database Automation

Folder: `08_Programmability`

### 09. SQL Analytics Practice
Apply SQL concepts to business reporting and data analysis.

Topics:
- GROUP_CONCAT()
- Pivot-Style Reports
- Conditional Aggregation
- Department-Wise Analysis
- Employee Salary Analysis
- Ranking Analysis
- Running Totals
- Percentage Calculations
- Business Data Analysis
- Real-World SQL Queries

Folder: `09_Analytics_Practice`

## Getting Started

### Requirements

1. MySQL Server 8.0 or later.
2. MySQL Workbench.
3. Basic computer knowledge.

### Installation and Setup

**Step 1: Install MySQL**

Download and install MySQL Server and MySQL Workbench.

**Step 2: Connect to MySQL Server**

Open MySQL Workbench and connect to your local MySQL instance.

**Step 3: Create the Practice Database**

Open and execute:

`01_Fundamentals/03_create_database_tables.sql`

This script creates the `company_training` database and the following main tables:

- employees
- departments

It also inserts sample records for practice.

**Step 4: Select the Database**

Execute:

`01_Fundamentals/02_environment_setup.sql`

**Step 5: Start Learning**

Follow the numbered folders in sequence, from Module 01 to Module 09.

Open each SQL file individually, execute the queries, and examine the results.

## Sample Database Structure

Database Name: `company_training`

| Table | Description |
|---|---|
| employees | Employee details, salary, department, age and city |
| departments | Department names and locations |

Additional practice tables are created in relevant modules.

## Learning Outcomes

After completing this course, learners will be able to:

- Understand relational databases and SQL fundamentals.
- Create and manage databases and tables.
- Retrieve and manipulate records using SQL queries.
- Apply filtering, sorting, and aggregation techniques.
- Establish relationships between database tables.
- Write joins and nested queries.
- Use built-in SQL functions.
- Design databases using keys and constraints.
- Apply normalization principles.
- Write advanced queries using CTEs and window functions.
- Understand views, indexes, and transactions.
- Develop stored procedures, functions, and triggers.
- Perform business analysis using SQL.
- Solve practical database problems.

## Important Notes

- Execute the database setup script before running dependent lessons.
- Follow the recommended module sequence.
- Practice queries using the provided sample database.
- Always use appropriate WHERE conditions when updating or deleting records.
- DROP and TRUNCATE operations can permanently remove database objects or records.
- Run transaction examples only on practice data.
- Some database operations may require appropriate MySQL privileges.
- These scripts are written for MySQL and may require changes for other database systems.

## Recommended Learning Approach

1. Understand the concept.
2. Study the SQL syntax.
3. Execute the provided query.
4. Analyze the output.
5. Modify the query and experiment with different conditions.
6. Apply the concept to a real-world scenario.

## Repository Information

**Project:** SQL Master Course

**Repository:** [Vimal4hckr/sql-master-course](https://github.com/Vimal4hckr/sql-master-course)

**Technology:** MySQL

**Content:** 9 Learning Modules

**Purpose:** SQL Learning, Database Management, and Data Analytics Practice

---

Developed as a structured SQL learning resource for students, beginners, and aspiring data analysts.