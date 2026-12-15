-- Trainer copy: suggested answers (run on a freshly loaded company_db)
USE company_db;
-- Basic retrieval
CREATE TABLE Students (student_id INT PRIMARY KEY, name VARCHAR(100), age INT, city VARCHAR(50), email VARCHAR(100));
INSERT INTO Students VALUES (1,'Anu',19,'Chennai','anu@example.com'),(2,'Bala',23,'Salem',NULL),(3,'Arjun',21,'Chennai','arjun@example.com'),
(4,'Deepa',18,'Madurai','deepa@example.com'),(5,'Ezhil',22,'Chennai',NULL),(6,'Farook',20,'Trichy','farook@example.com'),(7,'Gita',24,'Salem','gita@example.com'),
(8,'Hari',19,'Chennai','hari@example.com'),(9,'Indu',20,'Madurai','indu@example.com'),(10,'Jai',17,'Chennai','jai@example.com');
SELECT * FROM Students;
SELECT name, city FROM Students;
-- Filtering
SELECT * FROM Students WHERE city = 'Chennai';
SELECT * FROM Students WHERE age BETWEEN 18 AND 22;
SELECT * FROM Students WHERE name LIKE 'A%';
SELECT * FROM Students WHERE email IS NULL;
-- Sorting
SELECT * FROM Employees ORDER BY salary DESC;
SELECT * FROM Employees ORDER BY joining_date DESC LIMIT 5;
-- Aggregation
SELECT department_id, COUNT(*), AVG(salary) FROM Employees GROUP BY department_id;
SELECT department_id, COUNT(*) FROM Employees GROUP BY department_id HAVING COUNT(*) >= 5;
-- Joins
SELECT e.employee_name, d.department_name FROM Employees e JOIN Departments d ON e.department_id = d.department_id;
SELECT d.department_name FROM Departments d LEFT JOIN Employees e ON e.department_id = d.department_id WHERE e.employee_id IS NULL;
SELECT c.name FROM Customers c LEFT JOIN Orders o ON o.customer_id = c.id WHERE o.id IS NULL;
-- Subqueries
SELECT employee_name FROM Employees WHERE salary > (SELECT AVG(salary) FROM Employees);
SELECT MAX(salary) FROM Employees WHERE salary < (SELECT MAX(salary) FROM Employees);
SELECT p.name FROM Products p WHERE p.price > (SELECT AVG(p2.price) FROM Products p2 WHERE p2.category = p.category);
-- Window functions
SELECT employee_name, department_id, DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS r FROM Employees;
WITH x AS (SELECT employee_name, department_id, salary, DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) AS r FROM Employees) SELECT * FROM x WHERE r <= 3;
WITH m AS (SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(amount) AS sales FROM Orders GROUP BY DATE_FORMAT(order_date,'%Y-%m')) SELECT month, sales, SUM(sales) OVER (ORDER BY month) AS running_total FROM m;
-- Data quality
SELECT email, COUNT(*) FROM Customers GROUP BY email HAVING COUNT(*) > 1;
SELECT o.* FROM Orders o LEFT JOIN Customers c ON c.id = o.customer_id WHERE c.id IS NULL;
SELECT p.name FROM Products p LEFT JOIN OrderItems i ON i.product_id = p.id WHERE i.product_id IS NULL;
-- Reporting
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(amount) AS sales FROM Orders GROUP BY DATE_FORMAT(order_date,'%Y-%m');
SELECT status, SUM(amount) FROM Invoices GROUP BY status;
WITH m AS (SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(amount) AS sales FROM Orders GROUP BY DATE_FORMAT(order_date,'%Y-%m')) SELECT month, sales, LAG(sales) OVER (ORDER BY month) AS previous FROM m;
-- Design
CREATE TABLE Courses (course_id INT PRIMARY KEY, course_name VARCHAR(100) NOT NULL);
CREATE TABLE Enrollments (student_id INT, course_id INT, PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id), FOREIGN KEY (course_id) REFERENCES Courses(course_id));
