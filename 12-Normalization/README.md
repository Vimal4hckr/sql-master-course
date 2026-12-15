# Module 12: Normalization and Database Design

| Form | Core idea |
|---|---|
| 1NF | Atomic values, no repeating groups |
| 2NF | 1NF, and non-key columns depend on the whole key |
| 3NF | 2NF, and no transitive dependency on the key |
| BCNF | Every determinant is a candidate key |

## Before
```text
StudentID | StudentName | Course1 | Course2
1 | Meena | SQL | Python
2 | Arun | SQL | Excel
```
Repeating course columns are hard to extend and query.

## After
Run this in a new database.

```sql
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);
CREATE TABLE Enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
```

## Design Checklist
- Use clear, consistent names.
- Choose data types that fit the values.
- Define primary and foreign keys.
- Add NOT NULL, UNIQUE and CHECK where needed.
- Store one value per column.
- Normalise first; denormalise only for a proven need.
- Document relationships and business rules.

---

**Next:** [Errors and Solutions](../13-SQL-Errors-and-Solutions/README.md)
