-- Task 7: Filtering Using Subqueries
-- Student-Course Database

-- 1. Students who scored more than the average marks of all students
SELECT *
FROM students
WHERE marks > (SELECT AVG(marks) FROM students);
-- Result: only students whose marks exceed the overall average

-- 2. Students enrolled in the course with the highest number of enrollments
SELECT *
FROM students
WHERE course_id = (
    SELECT course_id
    FROM students
    GROUP BY course_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);
-- Result: all students belonging to the single most-enrolled course
