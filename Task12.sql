-- Task 12: The COMMIT and ROLLBACK Commands
-- Student-Course Database

-- 1. Undo the Task 11 changes using ROLLBACK and verify the table is unchanged
ROLLBACK;

SELECT * FROM students;
-- Result: student_id 1 and 2 revert to original marks;
-- student_id 201 no longer exists

-- 2. Repeat the same updates in a new transaction and COMMIT permanently
START TRANSACTION;

UPDATE students SET marks = marks + 5 WHERE student_id = 1;
UPDATE students SET marks = marks + 5 WHERE student_id = 2;

INSERT INTO students (student_id, student_name, city, course_id, marks)
VALUES (201, 'Neha Sharma', 'Bangalore', 101, 78);

COMMIT;
-- Result: changes are now permanently saved to the students table
