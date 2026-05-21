
-- TASK 2: PRIMARY KEY AND UNIQUENESS AUDIT

-- 1. Duplicate primary key values (e.g., student_id)
SELECT student_id, COUNT(*) FROM students GROUP BY student_id HAVING COUNT(*) > 1;

-- 2. Duplicate candidate key values (e.g., email)
SELECT email, COUNT(*) FROM students GROUP BY email HAVING COUNT(*) > 1;

-- 3. Duplicate enrollment records (Composite Key)
SELECT student_id, course_id, COUNT(*) 
FROM enrollments GROUP BY student_id, course_id HAVING COUNT(*) > 1;

-- TASK 3: FOREIGN KEY AND RELATIONSHIP AUDIT

-- 1. Students linked to missing batches
SELECT s.student_id, s.batch_id 
FROM students s 
LEFT JOIN batches b ON s.batch_id = b.batch_id 
WHERE s.batch_id IS NOT NULL AND b.batch_id IS NULL;

-- 2. Enrollments linked to missing students
SELECT e.student_id, e.course_id 
FROM enrollments e 
LEFT JOIN students s ON e.student_id = s.student_id 
WHERE s.student_id IS NULL;

-- 3. Submissions linked to missing problems
SELECT sub.submission_id, sub.problem_id 
FROM submissions sub 
LEFT JOIN problems p ON sub.problem_id = p.problem_id 
WHERE p.problem_id IS NULL;

-- 4. Test results linked to missing test cases
SELECT tr.result_id, tr.test_case_id 
FROM test_results tr 
LEFT JOIN test_cases tc ON tr.test_case_id = tc.test_case_id 
WHERE tc.test_case_id IS NULL;