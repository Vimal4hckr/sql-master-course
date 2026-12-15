# SQL Query Cheat Sheet (107 Patterns)

Written for MySQL 8+. Patterns 1-13 use a separate `shop_db` and show syntax one at a time: pattern 9 renames `Products` and pattern 11 drops it, so rename or recreate it before continuing. Others use example table and column names; adapt them to your schema.

| No. | Pattern | SQL |
|---|---|---|
| 1 | Create database | `CREATE DATABASE shop_db;` |
| 2 | Use database | `USE shop_db;` |
| 3 | Show databases | `SHOW DATABASES;` |
| 4 | Create table | `CREATE TABLE Products (id INT PRIMARY KEY, name VARCHAR(80));` |
| 5 | Show tables | `SHOW TABLES;` |
| 6 | Describe table | `DESCRIBE Products;` |
| 7 | Add column | `ALTER TABLE Products ADD price DECIMAL(10,2);` |
| 8 | Modify column | `ALTER TABLE Products MODIFY name VARCHAR(120);` |
| 9 | Rename table | `RENAME TABLE Products TO StoreProducts;` |
| 10 | Drop column | `ALTER TABLE Products DROP COLUMN price;` |
| 11 | Drop table | `DROP TABLE Products;` |
| 12 | Insert one row | `INSERT INTO Products (id,name) VALUES (1,'Keyboard');` |
| 13 | Insert many rows | `INSERT INTO Products VALUES (2,'Mouse'), (3,'Monitor');` |
| 14 | Select all | `SELECT * FROM Products;` |
| 15 | Select columns | `SELECT name, price FROM Products;` |
| 16 | Distinct values | `SELECT DISTINCT category FROM Products;` |
| 17 | Alias column | `SELECT name AS product_name FROM Products;` |
| 18 | Filter equal | `SELECT * FROM Products WHERE category='Electronics';` |
| 19 | Filter not equal | `SELECT * FROM Products WHERE category <> 'Food';` |
| 20 | Greater than | `SELECT * FROM Products WHERE price > 1000;` |
| 21 | Range | `SELECT * FROM Products WHERE price BETWEEN 500 AND 2000;` |
| 22 | List match | `SELECT * FROM Products WHERE category IN ('IT','Office');` |
| 23 | Pattern starts | `SELECT * FROM Products WHERE name LIKE 'S%';` |
| 24 | Pattern contains | `SELECT * FROM Products WHERE name LIKE '%pro%';` |
| 25 | Pattern ends | `SELECT * FROM Products WHERE name LIKE '%x';` |
| 26 | Missing values | `SELECT * FROM Products WHERE price IS NULL;` |
| 27 | Not missing | `SELECT * FROM Products WHERE price IS NOT NULL;` |
| 28 | Sort ascending | `SELECT * FROM Products ORDER BY price ASC;` |
| 29 | Sort descending | `SELECT * FROM Products ORDER BY price DESC;` |
| 30 | Top rows (MySQL) | `SELECT * FROM Products LIMIT 10;` |
| 31 | Skip rows | `SELECT * FROM Products LIMIT 10 OFFSET 20;` |
| 32 | Count rows | `SELECT COUNT(*) FROM Products;` |
| 33 | Count unique | `SELECT COUNT(DISTINCT category) FROM Products;` |
| 34 | Sum values | `SELECT SUM(price) FROM Products;` |
| 35 | Average | `SELECT AVG(price) FROM Products;` |
| 36 | Minimum | `SELECT MIN(price) FROM Products;` |
| 37 | Maximum | `SELECT MAX(price) FROM Products;` |
| 38 | Group by category | `SELECT category, COUNT(*) FROM Products GROUP BY category;` |
| 39 | Filter groups | `SELECT category, COUNT(*) FROM Products GROUP BY category HAVING COUNT(*)>2;` |
| 40 | Insert from SELECT | `INSERT INTO ArchiveProducts SELECT * FROM Products WHERE active=0;` |
| 41 | Update value | `UPDATE Products SET price=1200 WHERE id=1;` |
| 42 | Increase by percent | `UPDATE Products SET price=price*1.05 WHERE category='IT';` |
| 43 | Delete selected | `DELETE FROM Products WHERE id=3;` |
| 44 | Delete all rows | `DELETE FROM Products;` |
| 45 | Remove all rows fast | `TRUNCATE TABLE Products;` |
| 46 | Inner join | `SELECT * FROM Orders o JOIN Customers c ON o.customer_id=c.id;` |
| 47 | Left join | `SELECT * FROM Customers c LEFT JOIN Orders o ON c.id=o.customer_id;` |
| 48 | Right join | `SELECT * FROM Orders o RIGHT JOIN Customers c ON o.customer_id=c.id;` |
| 49 | Cross join | `SELECT * FROM Sizes CROSS JOIN Colors;` |
| 50 | Self join | `SELECT e.name,m.name FROM Staff e LEFT JOIN Staff m ON e.manager_id=m.id;` |
| 51 | Union | `SELECT city FROM Customers UNION SELECT city FROM Suppliers;` |
| 52 | Union all | `SELECT city FROM Customers UNION ALL SELECT city FROM Suppliers;` |
| 53 | Case expression | `SELECT name, CASE WHEN price>1000 THEN 'High' ELSE 'Standard' END FROM Products;` |
| 54 | Coalesce | `SELECT COALESCE(phone,'Unknown') FROM Customers;` |
| 55 | Uppercase | `SELECT UPPER(name) FROM Customers;` |
| 56 | Lowercase | `SELECT LOWER(name) FROM Customers;` |
| 57 | Trim spaces | `SELECT TRIM(name) FROM Customers;` |
| 58 | String length | `SELECT CHAR_LENGTH(name) FROM Customers;` |
| 59 | Concatenate | `SELECT CONCAT(first_name,' ',last_name) FROM Customers;` |
| 60 | Substring | `SELECT SUBSTRING(name,1,4) FROM Products;` |
| 61 | Replace text | `SELECT REPLACE(city,'Madras','Chennai') FROM Customers;` |
| 62 | Round number | `SELECT ROUND(price,2) FROM Products;` |
| 63 | Absolute value | `SELECT ABS(balance) FROM Accounts;` |
| 64 | Current date | `SELECT CURDATE();` |
| 65 | Current timestamp | `SELECT NOW();` |
| 66 | Extract year | `SELECT YEAR(order_date) FROM Orders;` |
| 67 | Date difference | `SELECT DATEDIFF(end_date,start_date) FROM Projects;` |
| 68 | Add date interval | `SELECT DATE_ADD(CURDATE(), INTERVAL 7 DAY);` |
| 69 | Create view | `CREATE VIEW ActiveProducts AS SELECT * FROM Products WHERE active=1;` |
| 70 | Read view | `SELECT * FROM ActiveProducts;` |
| 71 | Drop view | `DROP VIEW ActiveProducts;` |
| 72 | Create index | `CREATE INDEX idx_product_name ON Products(name);` |
| 73 | Unique index | `CREATE UNIQUE INDEX idx_sku ON Products(sku);` |
| 74 | Drop index | `DROP INDEX idx_product_name ON Products;` |
| 75 | Start transaction | `START TRANSACTION;` |
| 76 | Commit | `COMMIT;` |
| 77 | Rollback | `ROLLBACK;` |
| 78 | Savepoint | `SAVEPOINT before_change;` |
| 79 | Rollback to savepoint | `ROLLBACK TO SAVEPOINT before_change;` |
| 80 | Subquery above average | `SELECT * FROM Products WHERE price>(SELECT AVG(price) FROM Products);` |
| 81 | IN subquery | `SELECT * FROM Orders WHERE customer_id IN (SELECT id FROM Customers WHERE city='Chennai');` |
| 82 | EXISTS | `SELECT * FROM Customers c WHERE EXISTS (SELECT 1 FROM Orders o WHERE o.customer_id=c.id);` |
| 83 | CTE | `WITH Recent AS (SELECT * FROM Orders WHERE order_date>= '2026-01-01') SELECT * FROM Recent;` |
| 84 | Row number | `SELECT name, ROW_NUMBER() OVER(ORDER BY price DESC) FROM Products;` |
| 85 | Rank | `SELECT name, RANK() OVER(ORDER BY price DESC) FROM Products;` |
| 86 | Dense rank | `SELECT name, DENSE_RANK() OVER(ORDER BY price DESC) FROM Products;` |
| 87 | Previous row value | `SELECT order_date, LAG(amount) OVER(ORDER BY order_date) FROM Orders;` |
| 88 | Next row value | `SELECT order_date, LEAD(amount) OVER(ORDER BY order_date) FROM Orders;` |
| 89 | Running sum | `SELECT order_date, SUM(amount) OVER(ORDER BY order_date) FROM Orders;` |
| 90 | Partition average | `SELECT name, category, AVG(price) OVER(PARTITION BY category) FROM Products;` |
| 91 | Find duplicates | `SELECT email, COUNT(*) FROM Customers GROUP BY email HAVING COUNT(*)>1;` |
| 92 | Find second highest distinct salary | `SELECT MAX(salary) FROM Employees WHERE salary < (SELECT MAX(salary) FROM Employees);` |
| 93 | Nth highest salary pattern | `SELECT salary FROM (SELECT DISTINCT salary, DENSE_RANK() OVER(ORDER BY salary DESC) r FROM Employees) x WHERE r=3;` |
| 94 | Employees no department | `SELECT * FROM Employees WHERE department_id IS NULL;` |
| 95 | Department employee count | `SELECT department_id, COUNT(*) FROM Employees GROUP BY department_id;` |
| 96 | Top 3 per department | `WITH x AS (SELECT *, DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) r FROM Employees) SELECT * FROM x WHERE r<=3;` |
| 97 | Monthly sales | `SELECT YEAR(order_date), MONTH(order_date), SUM(amount) FROM Orders GROUP BY YEAR(order_date), MONTH(order_date);` |
| 98 | Customers with no orders | `SELECT c.* FROM Customers c LEFT JOIN Orders o ON o.customer_id=c.id WHERE o.id IS NULL;` |
| 99 | Products never ordered | `SELECT p.* FROM Products p LEFT JOIN OrderItems i ON i.product_id=p.id WHERE i.product_id IS NULL;` |
| 100 | Conditional count | `SELECT COUNT(CASE WHEN status='Paid' THEN 1 END) AS paid_count FROM Invoices;` |
| 101 | Conditional sum | `SELECT SUM(CASE WHEN status='Paid' THEN amount ELSE 0 END) FROM Invoices;` |
| 102 | Pagination example | `SELECT * FROM Products ORDER BY id LIMIT 20 OFFSET 40;` |
| 103 | Explain query plan | `EXPLAIN SELECT * FROM Employees WHERE city='Chennai';` |
| 104 | Analyze table | `ANALYZE TABLE Employees;` |
| 105 | Create user (admin) | `CREATE USER 'analyst'@'localhost' IDENTIFIED BY 'StrongPassword';` |
| 106 | Grant read access | `GRANT SELECT ON company_db.* TO 'analyst'@'localhost';` |
| 107 | Revoke access | `REVOKE SELECT ON company_db.* FROM 'analyst'@'localhost';` |
