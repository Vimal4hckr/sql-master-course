SQL MASTER COURSE
MySQL 8.0+ | Recommended: MySQL 8.4 LTS

COURSE CONTENT
01_Fundamentals       Database concepts, environment, database and table creation
02_SQL_Basics         SELECT, filtering, operators, sorting, INSERT, UPDATE, DELETE
03_Aggregation        Aggregate functions, GROUP BY, HAVING, conditional aggregation
04_Database_Design    Data types, constraints, keys, ALTER, DROP, TRUNCATE, normalization
05_Joins_Subqueries   INNER/LEFT/RIGHT, SELF/CROSS joins, subqueries, EXISTS, UNION
06_SQL_Functions      String, numeric, date, NULL functions and CASE
07_Advanced_SQL       CTE, window functions, views, indexes and transactions
08_Programmability    Stored procedures, user-defined functions and triggers
09_Analytics_Practice GROUP_CONCAT, pivot-style reports and real-world analytics

HOW TO START
1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL Server.
3. Open and execute 01_Fundamentals/03_create_database_tables.sql.
   This creates company_training and the shared departments and employees tables.
4. Execute the remaining numbered files in folder order.
5. Run each lesson file separately and review the result grid.

IMPORTANT EXECUTION NOTES
- 01_introduction.sql contains server-level discovery queries and can be run first.
- 02_environment_setup.sql expects company_training to have been created.
- The shared practice dataset is created by 03_create_database_tables.sql.
- The setup script avoids adding duplicate sample employees when run again.
- Some lessons create additional practice tables, views, indexes, procedures,
  functions, triggers or audit records.
- CREATE OR REPLACE / DROP IF EXISTS statements are used where appropriate
  to make selected lessons easier to rerun.
- Run UPDATE and DELETE only with a correct WHERE clause.
- DROP and TRUNCATE permanently remove database objects or rows.
- Transaction examples should be run on practice data only.
- Stored functions and triggers may require suitable privileges.
- MySQL uses conditional aggregation for pivot-style reports; it does not
  provide the SQL Server-style PIVOT keyword.

SAMPLE DATABASE
Database: company_training
Main tables: employees, departments
Additional practice tables are created in the relevant lessons.

RECOMMENDED TEACHING METHOD
Explain the concept, demonstrate the query, execute it, inspect the output,
then ask students to modify the query using a different condition or value.
