USE company_training;

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    age INT CHECK (age >= 18),
    city VARCHAR(50) DEFAULT 'Chennai'
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS student_enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

INSERT INTO students (student_name, email, age)
VALUES ('Arun', 'arun.student@example.com', 22),
       ('Priya', 'priya.student@example.com', 23)
ON DUPLICATE KEY UPDATE student_name = VALUES(student_name);

INSERT INTO courses (course_name)
VALUES ('Python'), ('Java'), ('SQL')
ON DUPLICATE KEY UPDATE course_name = VALUES(course_name);

SELECT * FROM students;
SELECT * FROM courses;
