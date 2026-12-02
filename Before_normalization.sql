USE college_normalization_comparison;

-- View the unnormalized/redundant student and department data.
SELECT *
FROM StudentDepartment
ORDER BY department_id, student_id;

-- Department information is repeated for students in the same department.
SELECT department_id, department_name, department_office,
       COUNT(*) AS student_count
FROM StudentDepartment
GROUP BY department_id, department_name, department_office;
