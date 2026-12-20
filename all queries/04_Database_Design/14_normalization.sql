USE company_training;

-- 1NF: store one course per row; do not keep comma-separated course lists.
CREATE TABLE IF NOT EXISTS enrollment_1nf (
    student_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (student_id, course_name)
);

-- A normalized design separates students, courses and their relationship.
CREATE TABLE IF NOT EXISTS norm_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS norm_courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS norm_enrollments (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES norm_students(student_id),
    FOREIGN KEY (course_id) REFERENCES norm_courses(course_id)
);

-- 2NF: every non-key attribute must depend on the whole candidate key.
-- 3NF: non-key attributes must not depend on other non-key attributes.
