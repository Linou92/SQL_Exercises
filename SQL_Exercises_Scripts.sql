-- 1) DDL: Data Definition Language
-- Creates a new database named school_management.
CREATE DATABASE school_management;

-- Creates the database ONLY if it doesn't already exist.
-- Also sets text encoding so letters like åäö work well.
CREATE DATABASE IF NOT EXISTS school_management
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Selects the database so the tables are created inside school_management.
USE school_management;

-- CREATE TABLE: courses
-- Each row = one course.
CREATE TABLE IF NOT EXISTS courses (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    );


-- 2) DML: Data Manipulation Language
-- Adds courses data into the courses table.
INSERT INTO courses (course_name, credits) VALUES
('Java Programming', '5'),
('SQL Basics', '3'),
('Web Development', '2');

-- UPDATE changes existing rows.
UPDATE courses SET credits = '7' WHERE id = 1;

-- DELETE removes a row.
DELETE FROM courses WHERE id = 2;


-- 3) DQL: Data Query Language
-- Shows all columns and all students.
SELECT * FROM student;

-- Shows only students in group 8.
SELECT * FROM student WHERE class_group = '8';

-- Shows students whose name starts with "J".
SELECT * FROM student WHERE name LIKE 'J%';


-- 4) JOINS AND RELATIONSHIPS
SELECT * FROM student stu INNER JOIN attendance att ON stu.id = att.student_id;
SELECT * FROM student stu LEFT JOIN attendance att ON stu.id = att.student_id;


-- 5) AGGREGATION AND GROUPING
SELECT COUNT(*) AS total_students FROM student;
SELECT status, COUNT(*) AS total FROM attendance GROUP BY status;
SELECT student.name, COUNT(*) AS present_days FROM student INNER JOIN attendance ON student.id = attendance.student_id WHERE attendance.status = 'Present' GROUP BY student.id, student.name;