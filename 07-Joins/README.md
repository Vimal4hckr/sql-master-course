# Module 07: Joins

| Join | Result |
|---|---|
| INNER JOIN | Only matching rows |
| LEFT JOIN | All left rows plus matches |
| RIGHT JOIN | All right rows plus matches |
| FULL OUTER JOIN | All rows from both sides (MySQL needs UNION) |
| CROSS JOIN | Every combination |
| SELF JOIN | A table joined to itself |

### INNER JOIN
```sql
SELECT e.employee_name, d.department_name
FROM Employees AS e
INNER JOIN Departments AS d
    ON e.department_id = d.department_id;
```

### LEFT JOIN: include employees without a department
```sql
SELECT e.employee_name, d.department_name
FROM Employees AS e
LEFT JOIN Departments AS d
    ON e.department_id = d.department_id;
```

### Find departments with no employees
```sql
SELECT d.department_id, d.department_name
FROM Departments AS d
LEFT JOIN Employees AS e
    ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;
```

### SELF JOIN: employee and manager
```sql
SELECT e.employee_name AS employee,
       m.employee_name AS manager
FROM Employees AS e
LEFT JOIN Employees AS m
    ON e.manager_id = m.employee_id;
```

### FULL OUTER JOIN pattern
`TableA` and `TableB` are placeholders.

```sql
SELECT a.id, a.value, b.value
FROM TableA AS a
LEFT JOIN TableB AS b ON a.id = b.id
UNION
SELECT b.id, a.value, b.value
FROM TableA AS a
RIGHT JOIN TableB AS b ON a.id = b.id;
```

---

**Next:** [SQL Functions](../08-Functions/README.md)
