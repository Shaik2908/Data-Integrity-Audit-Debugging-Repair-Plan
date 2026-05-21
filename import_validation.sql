
-- 1. Row count of each table
SELECT 'students' AS table_name, COUNT(*) AS total_rows FROM students
UNION ALL
SELECT 'submissions', COUNT(*) FROM submissions
UNION ALL
SELECT 'enrollments', COUNT(*) FROM enrollments;

-- 2. Number of distinct primary key values
SELECT 'students' AS table_name, COUNT(DISTINCT student_id) AS distinct_pks FROM students
UNION ALL
SELECT 'submissions', COUNT(DISTINCT submission_id) FROM submissions;

-- 3. Number of NULL 
SELECT 
    COUNT(CASE WHEN email IS NULL OR email = '' THEN 1 END) AS null_emails,
    COUNT(CASE WHEN first_name IS NULL OR first_name = '' THEN 1 END) AS null_names
FROM students;

SELECT 
    COUNT(CASE WHEN code_body IS NULL OR code_body = '' THEN 1 END) AS null_code
FROM submissions;

-- 4. Check if any expected table is empty
SELECT table_name, table_rows 
FROM information_schema.tables 
WHERE table_schema = DATABASE() AND table_rows = 0;