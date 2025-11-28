CREATE DATABASE studentdb;
USE studentdb;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    city VARCHAR(100)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    duration VARCHAR(50)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students VALUES
(1, 'Rahul', 21, 'Bangalore'),
(2, 'Likith', 22, 'Mysore'),
(3, 'Arjun', 20, 'Tumkur');

INSERT INTO courses VALUES
(101, 'Java Full Stack', '6 Months'),
(102, 'Python Development', '4 Months'),
(103, 'Data Science', '8 Months');

INSERT INTO enrollments VALUES
(1, 1, 101),
(2, 2, 101),
(3, 3, 103);

SELECT students.name, courses.course_name
FROM students
JOIN enrollments ON students.student_id = enrollments.student_id
JOIN courses ON enrollments.course_id = courses.course_id;

SELECT course_name, COUNT(*) AS student_count
FROM courses
JOIN enrollments ON courses.course_id = enrollments.course_id
GROUP BY course_name;
