-- Task 2: Grouping Your Data
-- Student-Course Database

-- 1. Average marks of students in each course
SELECT course_id, AVG(marks) AS avg_marks
FROM students
GROUP BY course_id;
-- Result: one row per course_id with its average marks

-- 2. Count of students enrolled in each course
SELECT course_id, COUNT(*) AS student_count
FROM students
GROUP BY course_id;
-- Result: one row per course_id with the number of enrolled students
