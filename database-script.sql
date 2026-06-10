START TRANSACTION;

DROP DATABASE IF EXISTS school_db;
CREATE DATABASE school_db;
USE school_db;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
                          student_id INT PRIMARY KEY AUTO_INCREMENT,
                          student_name VARCHAR(100) NOT NULL,
                          email VARCHAR(100)
);

CREATE TABLE courses (
                         course_id INT PRIMARY KEY AUTO_INCREMENT,
                         course_name VARCHAR(100) NOT NULL,
                         instructor VARCHAR(100)
);

CREATE TABLE enrollments (
                             enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
                             student_id INT NOT NULL,
                             course_id INT NOT NULL,
                             enrollment_date DATE NOT NULL,
                             FOREIGN KEY (student_id) REFERENCES students(student_id),
                             FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students (student_name, email)
VALUES
    ('Nilanjana Choudhury', 'nilanjana@example.com'),
    ('Kanishka Ganguly', 'kanishka@example.com');

INSERT INTO courses (course_name, instructor)
VALUES
    ('Database Design', 'Ms. Smith'),
    ('Java Programming', 'Mr. Johnson');

INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES
    (1, 1, '2026-06-10'),
    (2, 2, '2026-06-10');

COMMIT;