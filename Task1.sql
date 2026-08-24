-- Task 1: Unions and Other Multiset Consolidations
-- Student-Course Database

-- 1. Distinct cities from students combined with distinct faculty names from courses (UNION)
SELECT city AS value FROM students
UNION
SELECT faculty_name AS value FROM courses;
-- Result: single column 'value' listing all unique cities and
-- faculty names together, duplicates removed

-- 2. Student names from two different courses, duplicates kept (UNION ALL)
SELECT student_name FROM students WHERE course_id = 101
UNION ALL
SELECT student_name FROM students WHERE course_id = 102;
-- Result: combined list of student names from course 101 and 102,
-- with duplicate names retained
