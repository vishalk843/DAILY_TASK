USE college_normalization_comparison;

-- Original Teaching relation before BCNF decomposition.
SELECT student_id, course_id, instructor_id
FROM Teaching
ORDER BY student_id, course_id;

-- Check the course assigned to each instructor in this sample.
SELECT instructor_id, COUNT(DISTINCT course_id) AS course_count
FROM Teaching
GROUP BY instructor_id;
