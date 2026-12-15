# Module 03: Tables, Data Types and Constraints

## Data Types
| Type | Use |
|---|---|
| INT | Whole numbers |
| DECIMAL(p,s) | Exact decimals such as money |
| VARCHAR(n) | Variable-length text |
| CHAR(n) | Fixed-length text |
| TEXT | Long text |
| DATE | Calendar date |
| TIME | Time of day |
| DATETIME | Date and time |
| BOOLEAN | True or false (stored as a small integer in MySQL) |

## Constraints
| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Unique and never NULL |
| FOREIGN KEY | Must match a key in the referenced table |
| NOT NULL | A value is required |
| UNIQUE | No duplicate values |
| CHECK | Value must pass a condition |
| DEFAULT | Used when no value is given |

## Examples
These use a separate practice database, `training_center`.

### Create and select a database
```sql
CREATE DATABASE training_center;
SHOW DATABASES;
USE training_center;
SELECT DATABASE();
```

### Create a table with constraints
```sql
CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    age INT CHECK (age >= 16),
    city VARCHAR(60) DEFAULT 'Not specified',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### ALTER TABLE
```sql
ALTER TABLE Students ADD phone VARCHAR(15);
ALTER TABLE Students MODIFY full_name VARCHAR(150) NOT NULL;
ALTER TABLE Students RENAME COLUMN city TO home_city;
ALTER TABLE Students DROP COLUMN phone;
```

### Inspect table structure
```sql
SHOW TABLES;
DESCRIBE Students;
SHOW CREATE TABLE Students;
```

## Relationships
- **One-to-one:** person and passport.
- **One-to-many:** one department, many employees.
- **Many-to-many:** students and courses, joined through a junction table.

`Departments` and `Employees` show one-to-many; you already created them in Module 02. A junction table (run it in `training_center`, after the `Students` example above):

```sql
CREATE TABLE Courses (course_id INT PRIMARY KEY, course_name VARCHAR(100));

CREATE TABLE StudentCourses (
    student_id INT,
    course_id INT,
    enrolled_on DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
```

---

**Next:** [SELECT and Filtering](../04-Select-and-Filtering/README.md)
