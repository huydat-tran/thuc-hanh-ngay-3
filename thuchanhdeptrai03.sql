CREATE DATABASE edu_pro;
USE edu_pro;

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);


CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
        ON DELETE SET NULL
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other')
);


CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 10000000),
('Tran Thi B - Math', 9000000),
('Le Van C - IT', 11000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('Database Basics', 1, 3, 2000000),
('Web Development', 1, 4, 2500000),
('Advanced Math', 2, 3, 1800000),
('Algorithms', 3, 4, 2700000),
('AI Introduction', 3, 3, 3000000),
('Unassigned Course', NULL, 2, 1500000); 

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2003-01-01', 'Male'),
('Student 2', '2003-02-02', 'Female'),
('Student 3', '2003-03-03', 'Male'),
('Student 4', '2003-04-04', 'Female'),
('Student 5', '2003-05-05', 'Male'),
('Student 6', '2003-06-06', 'Female'),
('Student 7', '2003-07-07', 'Male'),
('Student 8', '2003-08-08', 'Female'),
('Student 9', '2003-09-09', 'Male'),
('Student 10', '2003-10-10', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2026-01-01',8.5),
(2,1,'2026-01-02',7.0),
(3,2,'2026-01-03',9.0),
(4,2,'2026-01-04',6.5),
(5,3,'2026-01-05',7.5),
(6,3,'2026-01-06',8.0),
(7,4,'2026-01-07',9.5),
(8,4,'2026-01-08',NULL), 
(9,5,'2026-01-09',8.0),
(10,5,'2026-01-10',NULL), 
(1,2,'2026-01-11',7.5),
(2,3,'2026-01-12',6.0),
(3,4,'2026-01-13',8.5),
(4,5,'2026-01-14',9.0),
(5,1,'2026-01-15',7.0);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

SELECT 
    c.id AS course_id,
    c.course_name,
    t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;
    
SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT 
    s.id AS student_id,
    s.full_name,
    e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT 
    s.full_name AS student_name,
    c.course_name,
    t.full_name AS teacher_name
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT 
    t.full_name AS teacher_name,
    COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT 
    c.course_name,
    COUNT(e.id) * c.tuition_fee AS total_revenue
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

SELECT 
    s.full_name,
    COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.id
GROUP BY s.id, s.full_name, YEAR(e.date)
HAVING COUNT(e.course_id) >= 3;