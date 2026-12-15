# Module 01: Introduction to Databases and SQL

A **database** is an organised collection of related data. **SQL** (Structured Query Language) is used to define, read, change and control data in relational databases.

## Key Terms
| Term | Meaning | Example |
|---|---|---|
| Database | Organised collection of data | company_db |
| Table | Data in rows and columns | Employees |
| Row | One complete entry | One employee |
| Column | One attribute | salary |
| Primary key | Uniquely identifies a row | employee_id |
| Foreign key | Links a row to another table | department_id |
| Query | An instruction to the database | SELECT * FROM Employees; |

## DBMS vs RDBMS
A DBMS is any software that manages data. An RDBMS stores it in related tables using keys and constraints. Examples: MySQL, PostgreSQL, SQL Server, Oracle, SQLite.

## Command Categories
| Category | Purpose | Commands |
|---|---|---|
| DDL | Define structure | CREATE, ALTER, DROP, TRUNCATE |
| DML | Change data | INSERT, UPDATE, DELETE |
| DQL | Read data | SELECT |
| DCL | Manage permissions | GRANT, REVOKE |
| TCL | Control transactions | COMMIT, ROLLBACK, SAVEPOINT |

## Examples
Read these now; you will practise each in later modules.

### DDL examples
```sql
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(80)
);
ALTER TABLE Courses ADD duration_months INT;
TRUNCATE TABLE Courses;
DROP TABLE Courses;
```

### DML examples
```sql
-- The DDL example dropped Courses, so create it again
CREATE TABLE Courses (course_id INT PRIMARY KEY, course_name VARCHAR(80));

INSERT INTO Courses (course_id, course_name)
VALUES (1, 'SQL Fundamentals');
UPDATE Courses
SET course_name = 'SQL Mastery'
WHERE course_id = 1;
DELETE FROM Courses
WHERE course_id = 1;
```

### DQL example
```sql
SELECT course_id, course_name
FROM Courses;
```

### DCL example
```sql
-- Syntax and privilege names vary by database
CREATE USER IF NOT EXISTS analyst_user IDENTIFIED BY 'ChangeThis#1';
GRANT SELECT ON company_db.Employees TO analyst_user;
REVOKE SELECT ON company_db.Employees FROM analyst_user;
```

### TCL example
```sql
START TRANSACTION;
UPDATE Accounts
SET balance = balance - 500
WHERE account_id = 101;
UPDATE Accounts
SET balance = balance + 500
WHERE account_id = 202;
COMMIT;
-- Use ROLLBACK instead of COMMIT to undo uncommitted changes.
```

> `TRUNCATE` and `DROP` are destructive. Check the table name before running them.

---

**Next:** [Installation and Setup](../02-Installation-and-Setup/README.md)
