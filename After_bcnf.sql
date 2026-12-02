USE college_normalization_comparison;

DROP TABLE IF EXISTS StudentCourse;
DROP TABLE IF EXISTS InstructorCourse;

-- Instructor determines the course in this exercise.
CREATE TABLE InstructorCourse (
    instructor_id INT PRIMARY KEY,
    course_id INT NOT NULL
);

-- Student-instructor relationship is stored separately.
CREATE TABLE StudentCourse (
    student_id INT NOT NULL,
    instructor_id INT NOT NULL,
    PRIMARY KEY (student_id, instructor_id),
    CONSTRAINT fk_studentcourse_instructor
        FOREIGN KEY (instructor_id)
        REFERENCES InstructorCourse(instructor_id)
);

INSERT INTO InstructorCourse VALUES
(901, 81),
(902, 82),
(903, 83),
(904, 84);

INSERT INTO StudentCourse VALUES
(201, 901),
(202, 901),
(203, 902),
(204, 903),
(205, 902),
(201, 902),
(206, 904);

-- Reconstruct the original information using a JOIN.
SELECT sc.student_id, ic.course_id, sc.instructor_id
FROM StudentCourse AS sc
INNER JOIN InstructorCourse AS ic
    ON sc.instructor_id = ic.instructor_id
ORDER BY sc.student_id, ic.course_id;

-- Verification: number of students assigned to each instructor.
SELECT ic.instructor_id, ic.course_id,
       COUNT(sc.student_id) AS assigned_students
FROM InstructorCourse AS ic
LEFT JOIN StudentCourse AS sc
    ON ic.instructor_id = sc.instructor_id
GROUP BY ic.instructor_id, ic.course_id
ORDER BY ic.instructor_id;
