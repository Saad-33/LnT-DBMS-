-- Task 11: Transactions, Initiating a Transaction
-- Student-Course Database

-- Start a transaction; update marks of two students and insert one new student record
START TRANSACTION;

UPDATE students SET marks = marks + 5 WHERE student_id = 1;
UPDATE students SET marks = marks + 5 WHERE student_id = 2;

INSERT INTO students (student_id, student_name, city, course_id, marks)
VALUES (201, 'Neha Sharma', 'Bangalore', 101, 78);

-- Result: changes are staged within the open transaction and
-- are not yet permanent until COMMIT or ROLLBACK
