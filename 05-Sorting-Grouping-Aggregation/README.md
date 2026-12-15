# Module 05: Sorting, Grouping and Aggregation

| Function | Purpose |
|---|---|
| COUNT(*) | Counts rows |
| COUNT(column) | Counts non-NULL values |
| SUM() | Total |
| AVG() | Average |
| MIN() | Smallest |
| MAX() | Largest |

`WHERE` filters rows before grouping. `HAVING` filters groups afterwards.

### GROUP BY
```sql
SELECT department_id, COUNT(*) AS employee_count
FROM Employees
GROUP BY department_id;
```

### HAVING
```sql
SELECT department_id, AVG(salary) AS average_salary
FROM Employees
GROUP BY department_id
HAVING AVG(salary) > 40000;
```

### Useful analysis patterns
```sql
-- Total payroll by department
SELECT department_id, SUM(salary) AS payroll
FROM Employees
GROUP BY department_id;
-- Highest and lowest salary by city
SELECT city, MAX(salary) AS highest, MIN(salary) AS lowest
FROM Employees
GROUP BY city;
-- Departments with at least 3 employees
SELECT department_id, COUNT(*) AS staff_count
FROM Employees
GROUP BY department_id
HAVING COUNT(*) >= 3;
```

---

**Next:** [INSERT, UPDATE and DELETE](../06-Insert-Update-Delete/README.md)
