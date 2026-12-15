# Module 04: SELECT and Filtering

| Operator | Meaning | Example |
|---|---|---|
| = | Equal | salary = 45000 |
| <> or != | Not equal | city <> 'Chennai' |
| > and < | Greater, less | salary > 50000 |
| >= and <= | Or equal | salary >= 40000 |
| BETWEEN | Inclusive range | salary BETWEEN 30000 AND 60000 |
| IN | Any listed value | city IN ('Chennai','Salem') |
| LIKE | Pattern | employee_name LIKE 'A%' |
| IS NULL | Missing value | department_id IS NULL |
| AND, OR, NOT | Combine conditions | salary > 30000 AND city = 'Chennai' |

The first three lines of the first example are a template, not a runnable query.

### Basic SELECT syntax
```sql
-- Template: SELECT column1, column2 FROM table_name WHERE condition;
-- All columns
SELECT * FROM Employees;
-- Selected columns with aliases
SELECT employee_name AS name, salary AS monthly_salary
FROM Employees;
-- Unique city values
SELECT DISTINCT city
FROM Employees;
```

### Filtering examples
```sql
SELECT * FROM Employees
WHERE salary >= 40000;
SELECT * FROM Employees
WHERE city IN ('Chennai', 'Coimbatore');
SELECT * FROM Employees
WHERE employee_name LIKE 'A%'; -- starts with A
SELECT * FROM Employees
WHERE employee_name LIKE '%an'; -- ends with an
SELECT * FROM Employees
WHERE department_id IS NULL;
SELECT * FROM Employees
WHERE salary BETWEEN 30000 AND 50000;
```

### ORDER BY and LIMIT
```sql
SELECT employee_name, salary
FROM Employees
ORDER BY salary DESC
LIMIT 5;
SELECT employee_name, joining_date
FROM Employees
ORDER BY joining_date ASC;
```

> Written order: SELECT, FROM, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT. The database processes them in a different order.

---

**Next:** [Sorting, Grouping and Aggregation](../05-Sorting-Grouping-Aggregation/README.md)
