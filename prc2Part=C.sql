INSERT INTO StudentEnrollments (student_name, course_id, enrollment_date) VALUES
('Raj', 'CSE103', '2024-07-01');

START TRANSACTION;
UPDATE StudentEnrollments
SET enrollment_date = '2024-07-05'
WHERE student_name = 'Raj' AND course_id = 'CSE103';

START TRANSACTION;
UPDATE StudentEnrollments
SET enrollment_date = '2024-07-10'
WHERE student_name = 'Raj' AND course_id = 'CSE103';
COMMIT;
COMMIT;

UPDATE StudentEnrollments 
SET enrollment_date = '2024-07-01'
WHERE student_name = 'Raj' AND course_id = 'CSE103';

START TRANSACTION;
SELECT * FROM StudentEnrollments
WHERE student_name = 'Raj' AND course_id = 'CSE103'
FOR UPDATE;
UPDATE StudentEnrollments
SET enrollment_date = '2024-07-05'
WHERE student_name = 'Raj' AND course_id = 'CSE103';

START TRANSACTION;
SELECT * FROM StudentEnrollments
WHERE student_name = 'Raj' AND course_id = 'CSE103'
FOR UPDATE;
UPDATE StudentEnrollments
SET enrollment_date = '2024-07-10'
WHERE student_name = 'Raj' AND course_id = 'CSE103';
COMMIT;
COMMIT;

SELECT * FROM StudentEnrollments;
