-- Task 3: The HAVING Clause
-- Student-Course Database

-- 1. Courses having more than 5 students enrolled
SELECT course_id, COUNT(*) AS student_count
FROM students
GROUP BY course_id
HAVING COUNT(*) > 5;
-- Result: only courses whose enrolled student count exceeds 5

-- 2. Courses where average marks exceed 70
SELECT course_id, AVG(marks) AS avg_marks
FROM students
GROUP BY course_id
HAVING AVG(marks) > 70;
-- Result: only courses whose average marks are above 70
