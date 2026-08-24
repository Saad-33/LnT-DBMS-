-- Task 9: Derived Tables
-- Student-Course Database

-- Average marks per course using a derived table, filtered above 75
SELECT course_id, avg_marks
FROM (
    SELECT course_id, AVG(marks) AS avg_marks
    FROM students
    GROUP BY course_id
) AS course_avg
WHERE avg_marks > 75;
-- Result: only courses whose computed average marks exceed 75
