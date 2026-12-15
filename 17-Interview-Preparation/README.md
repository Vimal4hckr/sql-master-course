# Module 17: Interview Questions

**Q1. What is SQL?**

SQL stands for Structured Query Language. It is used to define, query, manipulate and control data in relational databases.

**Q2. What is a DBMS?**

A Database Management System is software used to store, organize, retrieve and manage data.

**Q3. What is an RDBMS?**

A DBMS based on the relational model, where data is organized into tables and relationships.

**Q4. What is a table?**

A database object that stores records in rows and attributes in columns.

**Q5. What is a primary key?**

A column or set of columns that uniquely identifies each row and cannot contain NULL.

**Q6. What is a foreign key?**

A column or set of columns that references a key in another or the same table.

**Q7. What is a candidate key?**

A minimal set of attributes that can uniquely identify a row.

**Q8. What is a composite key?**

A key made from two or more columns.

**Q9. What is a unique constraint?**

A rule that prevents duplicate values in the constrained key.

**Q10. What is NULL?**

A marker for missing or unknown information; it is not the same as zero or an empty string.

**Q11. How do you check NULL?**

Use IS NULL or IS NOT NULL, not = NULL.

**Q12. What is the difference between DELETE and TRUNCATE?**

DELETE removes rows and can use WHERE. TRUNCATE removes all rows efficiently; behavior and transaction rules depend on the database.

**Q13. What is DROP?**

DROP removes a database object such as a table or view.

**Q14. What is the difference between WHERE and HAVING?**

WHERE filters rows before grouping; HAVING filters grouped results.

**Q15. What is GROUP BY?**

It groups rows with common values so aggregate calculations can be performed per group.

**Q16. What is ORDER BY?**

It sorts the result set in ascending or descending order.

**Q17. What is DISTINCT?**

It removes duplicate rows from the selected result columns.

**Q18. What is an aggregate function?**

A function such as COUNT, SUM, AVG, MIN or MAX that summarizes multiple rows.

**Q19. What is a JOIN?**

A clause that combines rows from tables based on a related column or condition.

**Q20. INNER JOIN vs LEFT JOIN?**

INNER returns matches only. LEFT returns every left-table row plus matching right-table data.

**Q21. What is a SELF JOIN?**

A table is joined to itself, commonly to represent hierarchical relationships.

**Q22. What is a CROSS JOIN?**

It returns the Cartesian product of two tables.

**Q23. What is a subquery?**

A query nested inside another SQL statement.

**Q24. What is a correlated subquery?**

A subquery that references a value from the outer query and is evaluated in that context.

**Q25. What is EXISTS?**

A predicate that tests whether a subquery returns at least one row.

**Q26. What is UNION?**

It combines compatible result sets and removes duplicates.

**Q27. UNION vs UNION ALL?**

UNION removes duplicates; UNION ALL retains them and is often faster.

**Q28. What is a view?**

A named query that behaves like a virtual table when queried.

**Q29. What is an index?**

A data structure that can speed up data retrieval at the cost of storage and write overhead.

**Q30. Can too many indexes be harmful?**

Yes. They consume storage and add work to INSERT, UPDATE and DELETE operations.

**Q31. What is normalization?**

Structuring tables to reduce redundancy and prevent data anomalies.

**Q32. What is 1NF?**

Each field contains an atomic value and repeating groups are removed.

**Q33. What is 2NF?**

1NF plus no partial dependency of non-key attributes on part of a candidate key.

**Q34. What is 3NF?**

2NF plus removal of transitive dependencies of non-key attributes on keys.

**Q35. What is denormalization?**

Intentionally adding redundancy or precomputed data to improve certain read workloads.

**Q36. What is a transaction?**

A logical unit of work containing one or more database operations.

**Q37. What does ACID mean?**

Atomicity, Consistency, Isolation and Durability.

**Q38. COMMIT vs ROLLBACK?**

COMMIT makes a transaction's changes permanent; ROLLBACK undoes uncommitted changes.

**Q39. What is a SAVEPOINT?**

A marker within a transaction to which you can roll back.

**Q40. What is a stored procedure?**

A stored program containing SQL statements that can be invoked by name.

**Q41. What is a trigger?**

A database program that runs automatically in response to specified table events.

**Q42. What is a CTE?**

A Common Table Expression is a named temporary result set defined with WITH for one statement.

**Q43. What is a recursive CTE?**

A CTE that refers to itself, often used for hierarchies or sequences.

**Q44. What is a window function?**

A function that calculates across related rows without collapsing them into one grouped row.

**Q45. ROW_NUMBER vs RANK?**

ROW_NUMBER gives each row a unique sequence; RANK gives ties equal rank and leaves gaps.

**Q46. RANK vs DENSE_RANK?**

Both assign equal rank to ties; DENSE_RANK does not leave gaps after ties.

**Q47. What do LAG and LEAD do?**

They access values from a previous or following row in an ordered window.

**Q48. What is a constraint?**

A rule enforced by the database to maintain valid data.

**Q49. What is query optimization?**

Improving a query's execution efficiency using appropriate SQL, indexes, schema design and plan analysis.

**Q50. What is EXPLAIN?**

A command that displays the database's planned or actual query execution details, depending on the system.

**Q51. How do you find duplicate values?**

GROUP BY the target column and use HAVING COUNT(*) > 1.

---

**Back to:** [Course home](../README.md)
