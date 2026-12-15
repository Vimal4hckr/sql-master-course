# Module 13: Errors and Solutions

| Error | Message | Fix |
|---|---|---|
| 1045 | Access denied | Check the user name and password |
| 1046 | No database selected | Run USE company_db; |
| 1048 | Column cannot be null | Give a value for the NOT NULL column |
| 1052 | Column is ambiguous | Add the table alias, such as e.department_id |
| 1054 | Unknown column | Check the spelling and quotes around text |
| 1055 | Column not in GROUP BY | Add it to GROUP BY or aggregate it |
| 1062 | Duplicate entry | Use a new key value |
| 1064 | Syntax error | Check commas, brackets and keywords near the position shown |
| 1111 | Invalid use of group function | Move the aggregate condition to HAVING |
| 1146 | Table does not exist | Check the name and selected database |
| 1242 | Subquery returns more than 1 row | Use IN, or make the subquery return one value |
| 1451 | Cannot delete or update a parent row | Handle the child rows first |
| 1452 | Cannot add or update a child row | Insert the parent row first |

---

**Next:** [Practical Exercises](../14-Practice-Exercises/README.md)
