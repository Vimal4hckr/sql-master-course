# Module 09: Subqueries, Set Operators and CASE

A **subquery** is a query inside another statement.

### Single-value subquery
```sql
SELECT employee_name, salary
FROM Employees
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
);
```

### IN subquery
```sql
SELECT employee_name
FROM Employees
WHERE department_id IN (
    SELECT department_id
    FROM Departments
    WHERE department_name IN ('IT', 'HR')
);
```

### EXISTS
```sql
SELECT d.department_name
FROM Departments AS d
WHERE EXISTS (
    SELECT 1
    FROM Employees AS e
    WHERE e.department_id = d.department_id
);
```

### Correlated subquery
```sql
SELECT e.employee_name, e.salary, e.department_id
FROM Employees AS e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM Employees AS e2
    WHERE e2.department_id = e.department_id
);
```

### Set operators
```sql
SELECT city FROM Customers
UNION
SELECT city FROM Suppliers;
SELECT city FROM Customers
UNION ALL
SELECT city FROM Suppliers;
```

### CASE expression
```sql
SELECT employee_name, salary,
    CASE
        WHEN salary >= 70000 THEN 'Senior band'
        WHEN salary >= 45000 THEN 'Mid band'
        ELSE 'Entry band'
    END AS salary_category
FROM Employees;
```

## Set Operators
| Operator | Behaviour |
|---|---|
| UNION | Combine and remove duplicates |
| UNION ALL | Combine and keep duplicates |
| INTERSECT | Rows in both (support varies) |
| EXCEPT / MINUS | Rows in the first only (support varies) |

---

**Next:** [Views, Indexes and Transactions](../10-Views-Indexes-Transactions/README.md)
