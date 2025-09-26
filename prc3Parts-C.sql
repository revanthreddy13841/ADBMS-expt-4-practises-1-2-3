UPDATE StudentEnrollments SET enrollment_date = '2024-06-01' WHERE student_id = 1;
UPDATE StudentEnrollments SET enrollment_date = '2024-08-15' WHERE student_id = 1;
COMMIT;
 
SELECT * FROM StudentEnrollments WHERE student_id = 1 FOR UPDATE;
 
UPDATE StudentEnrollments SET enrollment_date = '2024-06-01' WHERE student_id = 1;
 
START TRANSACTION;
 
UPDATE StudentEnrollments SET enrollment_date = '2024-09-20' WHERE student_id = 1;
 
COMMIT;
 
START TRANSACTION ISOLATION LEVEL REPEATABLE READ; 
SELECT * FROM StudentEnrollments WHERE student_id = 1;
COMMIT;