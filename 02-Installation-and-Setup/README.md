# Module 02: Installation and Setup

## Steps
1. Install **MySQL 8 or later** (MySQL Community Server) and **MySQL Workbench**.
2. Open Workbench and connect to your local server.
3. Open [company_db.sql](../database/company_db.sql) and run the whole file.
4. Check it worked:

```sql
USE company_db;
SHOW TABLES;
SELECT * FROM Employees;
```

You should see 12 employees. All later modules use this database.

> Syntax such as `LIMIT`, `SHOW` and the date functions differs in PostgreSQL, SQL Server and Oracle.

---

**Next:** [Tables, Data Types and Constraints](../03-Tables-and-Constraints/README.md)
