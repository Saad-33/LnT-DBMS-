-- Task 13: Creating Tables, Creating and Using Views
-- Student-Course Database

-- 1. Create a view named top_scorers showing students with marks above 80
CREATE VIEW top_scorers AS
SELECT *
FROM students
WHERE marks > 80;
-- Result: view created successfully

-- 2. Select all records from the top_scorers view
SELECT * FROM top_scorers;
-- Result: returns all students currently scoring above 80 marks
