# Module 10: Views, Indexes and Transactions

A **view** is a saved query used like a table. An **index** speeds up reads but uses storage and slows writes.

### Views
```sql
CREATE VIEW IT_Employees AS
SELECT employee_id, employee_name, salary
FROM Employees
WHERE department_id = 10;
SELECT * FROM IT_Employees;
DROP VIEW IT_Employees;
```

### Indexes
```sql
CREATE INDEX idx_employee_city
ON Employees(city);
CREATE UNIQUE INDEX idx_employee_email
ON Employees(email);
SHOW INDEX FROM Employees;
DROP INDEX idx_employee_city ON Employees;
```

### Transactions and ACID
```sql
START TRANSACTION;
UPDATE Accounts
SET balance = balance - 1000
WHERE account_id = 1;
UPDATE Accounts
SET balance = balance + 1000
WHERE account_id = 2;
COMMIT;
-- If validation fails before commit:
-- ROLLBACK;
```

## ACID
| Property | Meaning |
|---|---|
| Atomicity | All of it happens, or none |
| Consistency | Rules and constraints stay true |
| Isolation | Concurrent transactions do not interfere unsafely |
| Durability | Committed changes persist |

In MySQL, use a transactional engine such as InnoDB.

---

**Next:** [CTEs and Window Functions](../11-CTEs-and-Window-Functions/README.md)
