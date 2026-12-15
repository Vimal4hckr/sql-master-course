# Module 08: SQL Functions

## String Functions
| Function | Purpose |
|---|---|
| UPPER(), LOWER() | Change case |
| CHAR_LENGTH() | Number of characters (LENGTH counts bytes) |
| CONCAT() | Join text |
| SUBSTRING() | Part of a string |
| TRIM() | Remove outer spaces |
| REPLACE() | Replace text |
| LEFT(), RIGHT() | Characters from either end |

## Numeric Functions
| Function | Purpose |
|---|---|
| ROUND(x,d) | Round to d places |
| CEIL(x) | Round up |
| FLOOR(x) | Round down |
| ABS(x) | Absolute value |
| MOD(a,b) | Remainder |
| POWER(a,b) | Exponent |

### String functions
```sql
SELECT UPPER(employee_name), CHAR_LENGTH(employee_name)
FROM Employees;
SELECT CONCAT(employee_name, ' - ', city) AS employee_label
FROM Employees;
SELECT TRIM(city) AS clean_city
FROM Employees;
```

### Date and time functions – MySQL
```sql
SELECT CURDATE(), CURTIME(), NOW();
SELECT YEAR(joining_date), MONTH(joining_date),
       DAY(joining_date)
FROM Employees;
SELECT DATEDIFF(CURDATE(), joining_date) AS days_employed
FROM Employees;
SELECT DATE_ADD(CURDATE(), INTERVAL 30 DAY);
```

### NULL and conditional functions
```sql
SELECT COALESCE(phone, 'Not provided')
FROM Employees;
SELECT IFNULL(phone, 'Not provided')
FROM Employees;
SELECT CASE
    WHEN salary >= 60000 THEN 'High'
    WHEN salary >= 40000 THEN 'Medium'
    ELSE 'Entry'
END AS salary_band
FROM Employees;
```

---

**Next:** [Subqueries, Set Operators and CASE](../09-Subqueries-Sets-CASE/README.md)
