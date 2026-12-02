-- DBMS Day 2: Normalization - Comparison Version
CREATE DATABASE IF NOT EXISTS college_normalization_comparison;
USE college_normalization_comparison;

DROP TABLE IF EXISTS StudentCourse;
DROP TABLE IF EXISTS InstructorCourse;
DROP TABLE IF EXISTS Teaching;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS StudentDepartment;

-- Original table: department details are repeated for every student.
CREATE TABLE StudentDepartment (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(60) NOT NULL,
    department_id INT NOT NULL,
    department_name VARCHAR(50) NOT NULL,
    department_office VARCHAR(50)
);

INSERT INTO StudentDepartment VALUES
(201, 'Adithya', 401, 'CSE', 'Block A'),
(202, 'Meera',   401, 'CSE', 'Block A'),
(203, 'Nithin',  402, 'ECE', 'Block C'),
(204, 'Divya',   403, 'AIML', 'Block D'),
(205, 'Rahul',   402, 'ECE', 'Block C'),
(206, 'Kavya',   404, 'IT', 'Block B');

-- Teaching records used for the BCNF exercise.
CREATE TABLE Teaching (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    instructor_id INT NOT NULL,
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO Teaching VALUES
(201, 81, 901),
(202, 81, 901),
(203, 82, 902),
(204, 83, 903),
(205, 82, 902),
(201, 82, 902),
(206, 84, 904);

SELECT * FROM StudentDepartment;
SELECT * FROM Teaching;
