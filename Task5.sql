-- Task 5: Table Joins
-- Student-Course Database

-- 1. Student name, course name, and marks using INNER JOIN
SELECT s.student_name, c.course_name, s.marks
FROM students s
INNER JOIN courses c
    ON s.course_id = c.course_id;
-- Result: rows only for students who have a matching course

-- 2. All courses and their enrolled students using LEFT JOIN (including courses with no students)
SELECT c.course_name, s.student_name
FROM courses c
LEFT JOIN students s
    ON c.course_id = s.course_id;
-- Result: every course appears at least once; courses with no
-- students show NULL for student_name
