# Module 06: INSERT, UPDATE and DELETE

Always check the `WHERE` condition before changing data. Without it, every row is affected.

### INSERT
```sql
INSERT INTO Departments (department_id, department_name)
VALUES (50, 'Support');
INSERT INTO Employees
(employee_id, employee_name, department_id, salary, joining_date, city)
VALUES
(113, 'Sanjay', 50, 45000, '2025-06-10', 'Chennai'),
(114, 'Kavya', 50, 52000, '2024-11-02', 'Coimbatore');
```

### INSERT from another query
```sql
INSERT INTO FormerEmployees
(employee_id, employee_name)
SELECT employee_id, employee_name
FROM Employees
WHERE city = 'Chennai';
```

### UPDATE
```sql
UPDATE Employees
SET salary = salary * 1.10
WHERE department_id = 10;
```

### DELETE
```sql
DELETE FROM Employees
WHERE employee_id = 102;
```

### Safe modification workflow
```sql
-- 1. Preview the target rows
SELECT * FROM Employees
WHERE employee_id = 102;
-- 2. Run the intended change
UPDATE Employees
SET city = 'Chennai'
WHERE employee_id = 102;
-- 3. Verify the result
SELECT * FROM Employees
WHERE employee_id = 102;
```

> Practising here changes your data. To reset, run `DROP DATABASE company_db;` and load the setup file again.

---

**Next:** [Joins](../07-Joins/README.md)
