# Module 11: CTEs and Window Functions

A **CTE** names a query result for one statement. A **window function** calculates across rows without merging them.

| Function | Purpose |
|---|---|
| ROW_NUMBER() | Unique sequence |
| RANK() | Ties share a rank, with gaps |
| DENSE_RANK() | Ties share a rank, no gaps |
| LAG() / LEAD() | Previous / next row |
| SUM() OVER() | Running or grouped total |
| AVG() OVER() | Window average |

### Common Table Expression (CTE)
```sql
WITH HighEarners AS (
    SELECT employee_id, employee_name, salary
    FROM Employees
    WHERE salary >= 50000
)
SELECT *
FROM HighEarners
ORDER BY salary DESC;
```

### Multiple CTEs
```sql
WITH DepartmentTotals AS (
    SELECT department_id, COUNT(*) AS staff_count,
           AVG(salary) AS avg_salary
    FROM Employees
    GROUP BY department_id
),
LargeDepartments AS (
    SELECT *
    FROM DepartmentTotals
    WHERE staff_count >= 3
)
SELECT *
FROM LargeDepartments;
```

### Window functions
```sql
SELECT employee_name, department_id, salary,
    ROW_NUMBER() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS row_num,
    RANK() OVER (
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS salary_rank
FROM Employees;
```

### Top 2 salaries in each department
```sql
WITH RankedEmployees AS (
    SELECT employee_name, department_id, salary,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE salary_rank <= 2;
```

### Running total
```sql
SELECT order_date, amount,
    SUM(amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM Orders;
```

---

**Next:** [Normalization and Database Design](../12-Normalization/README.md)
