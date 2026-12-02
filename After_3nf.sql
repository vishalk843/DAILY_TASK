USE college_normalization_comparison;

DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;

-- Department information is stored only once.
CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    department_office VARCHAR(50) NOT NULL
);

-- Student stores only the department key.
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(60) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

INSERT INTO Department VALUES
(401, 'CSE', 'Block A'),
(402, 'ECE', 'Block C'),
(403, 'AIML', 'Block D'),
(404, 'IT', 'Block B');

INSERT INTO Student VALUES
(201, 'Adithya', 401),
(202, 'Meera', 401),
(203, 'Nithin', 402),
(204, 'Divya', 403),
(205, 'Rahul', 402),
(206, 'Kavya', 404);

-- Display student details with department details.
SELECT s.student_id, s.student_name,
       d.department_name, d.department_office
FROM Student AS s
INNER JOIN Department AS d
    ON s.department_id = d.department_id
ORDER BY s.student_id;

-- Verification: count students in each department.
SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM Department AS d
LEFT JOIN Student AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;
