-- Practice database for the SQL Master Course (MySQL 8+)
-- To start again from scratch, run: DROP DATABASE company_db;  then run this file.
CREATE DATABASE company_db;
USE company_db;

CREATE TABLE Departments (department_id INT PRIMARY KEY, department_name VARCHAR(50) NOT NULL);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY, employee_name VARCHAR(100) NOT NULL, department_id INT, manager_id INT,
    salary DECIMAL(10,2), joining_date DATE, city VARCHAR(50), email VARCHAR(100), phone VARCHAR(15),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id));
CREATE TABLE Customers (id INT PRIMARY KEY, name VARCHAR(100), first_name VARCHAR(50), last_name VARCHAR(50),
    email VARCHAR(100), phone VARCHAR(15), city VARCHAR(50));
CREATE TABLE Suppliers (id INT PRIMARY KEY, name VARCHAR(100), city VARCHAR(50));
CREATE TABLE Products (id INT PRIMARY KEY, name VARCHAR(80), category VARCHAR(50), price DECIMAL(10,2), sku VARCHAR(20), active BOOLEAN);
CREATE TABLE Orders (id INT PRIMARY KEY, customer_id INT, order_date DATE, amount DECIMAL(10,2));
CREATE TABLE OrderItems (order_id INT, product_id INT, quantity INT, unit_price DECIMAL(10,2));
CREATE TABLE Invoices (id INT PRIMARY KEY, order_id INT, status VARCHAR(10), amount DECIMAL(10,2));
CREATE TABLE Accounts (account_id INT PRIMARY KEY, balance DECIMAL(10,2));
CREATE TABLE FormerEmployees (employee_id INT, employee_name VARCHAR(100));
CREATE TABLE ArchiveProducts LIKE Products;
CREATE TABLE Sizes (size VARCHAR(5));
CREATE TABLE Colors (color VARCHAR(20));
CREATE TABLE Staff (id INT PRIMARY KEY, name VARCHAR(50), manager_id INT);
CREATE TABLE Projects (id INT PRIMARY KEY, start_date DATE, end_date DATE);
INSERT INTO Sizes VALUES ('S'), ('M'), ('L');
INSERT INTO Colors VALUES ('Red'), ('Blue');
INSERT INTO Staff VALUES (1,'Hema',NULL), (2,'Imran',1), (3,'John',1);
INSERT INTO Projects VALUES (1,'2026-01-05','2026-03-20'), (2,'2026-04-01','2026-06-15');

INSERT INTO Departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Sales'),
(40, 'Finance');

INSERT INTO Employees VALUES
(101, 'Ananya', 10, NULL, 75000, '2021-03-15', 'Chennai', 'ananya@example.com', 9000000101),
(102, 'Karthik', 10, 101, 62000, '2022-07-01', 'Coimbatore', 'karthik@example.com', NULL),
(103, 'Arun', 10, 101, 52000, '2023-01-20', 'Chennai', 'arun@example.com', 9000000103),
(104, 'Meena', 10, 101, 45000, '2024-05-06', 'Madurai', 'meena@example.com', 9000000104),
(105, 'Ravi', 10, 101, 45000, '2025-02-11', 'Chennai', 'ravi@example.com', NULL),
(106, 'Divya', 20, 101, 58000, '2022-11-30', 'Chennai', 'divya@example.com', 9000000106),
(107, 'Suresh', 20, 106, 38000, '2024-09-09', 'Salem', 'suresh@example.com', 9000000107),
(108, 'Priya', 30, 101, 66000, '2021-08-23', 'Coimbatore', 'priya@example.com', NULL),
(109, 'Aravind', 30, 108, 41000, '2025-06-10', 'Chennai', 'aravind@example.com', 9000000109),
(110, 'Lakshmi', 30, 108, 36000, '2025-11-03', 'Madurai', 'lakshmi@example.com', 9000000110),
(111, 'Vijayan', 20, 106, 32000, '2026-01-19', 'Salem', 'vijayan@example.com', NULL),
(112, 'Nisha', NULL, 101, 30000, '2026-04-02', 'Chennai', NULL, 9000000112);

INSERT INTO Customers VALUES
(1, 'Asha Raman', 'Asha', 'Raman', 'asha@example.com', 9100000001, 'Chennai'),
(2, 'Bala Kumar', 'Bala', 'Kumar', 'bala@example.com', NULL, 'Madurai'),
(3, 'Charan Das', 'Charan', 'Das', 'charan@example.com', 9100000003, 'Chennai'),
(4, 'Deepa S', 'Deepa', 'S', 'asha@example.com', 9100000004, 'Salem'),
(5, 'Elango M', 'Elango', 'M', 'elango@example.com', NULL, 'Trichy');

INSERT INTO Suppliers VALUES
(1, 'Star Traders', 'Chennai'),
(2, 'Metro Supplies', 'Bengaluru');

INSERT INTO Products VALUES
(1, 'Keyboard', 'IT', 900, 'KB01', 1),
(2, 'Mouse', 'IT', 450, 'MS01', 1),
(3, 'Monitor', 'Electronics', 8500, 'MN01', 1),
(4, 'Office Chair', 'Office', 4200, 'CH01', 1),
(5, 'Projector', 'Electronics', 32000, 'PJ01', 1),
(6, 'Stapler', 'Office', 150, 'ST01', 0);

INSERT INTO Orders VALUES
(1, 1, '2026-01-12', 9400),
(2, 2, '2026-01-28', 900),
(3, 1, '2026-02-05', 4200),
(4, 3, '2026-02-19', 32000),
(5, 1, '2026-03-03', 1350),
(6, 99, '2026-03-21', 450);

INSERT INTO OrderItems VALUES
(1, 3, 1, 8500),
(1, 1, 1, 900),
(2, 1, 1, 900),
(3, 4, 1, 4200),
(4, 5, 1, 32000),
(5, 2, 3, 450),
(6, 2, 1, 450);

INSERT INTO Invoices VALUES
(1, 1, 'Paid', 9400),
(2, 2, 'Paid', 900),
(3, 3, 'Unpaid', 4200),
(4, 4, 'Paid', 32000),
(5, 5, 'Unpaid', 1350);

INSERT INTO Accounts VALUES
(1, 5000),
(2, 3000),
(101, 2000),
(202, 1000);
