-- Task 15: Implementing Triggers
-- Student-Course Database

-- 1. Create a trigger before_student_delete that logs student_id and deletion
--    time into student_audit before a row is deleted from students
CREATE TABLE student_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    deleted_at DATETIME
);

DELIMITER //
CREATE TRIGGER before_student_delete
BEFORE DELETE ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_audit (student_id, deleted_at)
    VALUES (OLD.student_id, NOW());
END //
DELIMITER ;
-- Result: trigger created successfully

-- 2. Delete one student record and verify the trigger inserted a row into student_audit
DELETE FROM students WHERE student_id = 201;

SELECT * FROM student_audit;
-- Result: student_audit contains a new row with student_id = 201
-- and the timestamp of deletion
