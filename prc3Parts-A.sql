CREATE TABLE StudentEnrollments (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    course_id VARCHAR(10),
    enrollment_date DATE
);

INSERT INTO StudentEnrollments (student_id, student_name, course_id, enrollment_date) VALUES
(1, 'Ashish', 'CSE101', '2024-06-01'),
(2, 'Smaran', 'CSE102', '2024-06-01'),
(3, 'Vaibhav', 'CSE103', '2024-06-01');
 
UPDATE StudentEnrollments SET course_id = 'CSE101-A' WHERE student_id = 1;
UPDATE StudentEnrollments SET course_id = 'CSE102-A' WHERE student_id = 2;
COMMIT;
START TRANSACTION;
UPDATE StudentEnrollments SET course_id = 'CSE102-B' WHERE student_id = 2;
 
UPDATE StudentEnrollments SET course_id = 'CSE101-B' WHERE student_id = 1;
COMMIT;
