-- TASK 6: REPAIR SCRIPTS ON STAGING TABLES

-- Create staging tables to avoid altering original raw data
CREATE TABLE staging_submissions AS SELECT * FROM submissions;
CREATE TABLE staging_problems AS SELECT * FROM problems;
CREATE TABLE staging_enrollments AS SELECT * FROM enrollments;
CREATE TABLE staging_plagiarism_flags AS SELECT * FROM plagiarism_flags;


-- REPAIR 1: Fix Negative Scores

-- BEFORE
SELECT submission_id, score FROM staging_submissions WHERE score < 0;
-- CORRECTION (Update negative scores to 0)
UPDATE staging_submissions SET score = 0 WHERE score < 0;
-- AFTER
SELECT submission_id, score FROM staging_submissions WHERE score < 0;


-- REPAIR 2: Fix Invalid Difficulty

-- BEFORE
SELECT problem_id, difficulty FROM staging_problems WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');
-- CORRECTION (Map unknown/invalid difficulty to 'Medium' as default fallback)
UPDATE staging_problems SET difficulty = 'Medium' WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');
-- AFTER
SELECT problem_id, difficulty FROM staging_problems WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');

-- REPAIR 3: Remove Orphaned Enrollments

-- BEFORE
SELECT e.student_id, e.course_id FROM staging_enrollments e 
LEFT JOIN students s ON e.student_id = s.student_id WHERE s.student_id IS NULL;
-- CORRECTION (Delete enrollments for students that don't exist)
DELETE e FROM staging_enrollments e
LEFT JOIN students s ON e.student_id = s.student_id
WHERE s.student_id IS NULL;
-- AFTER
SELECT e.student_id, e.course_id FROM staging_enrollments e 
LEFT JOIN students s ON e.student_id = s.student_id WHERE s.student_id IS NULL;



-- REPAIR 4: Fix Plagiarism Scores > 100

-- BEFORE
SELECT flag_id, similarity_score FROM staging_plagiarism_flags WHERE similarity_score > 100;
-- CORRECTION (Cap scores at 100)
UPDATE staging_plagiarism_flags SET similarity_score = 100 WHERE similarity_score > 100;
-- AFTER
SELECT flag_id, similarity_score FROM staging_plagiarism_flags WHERE similarity_score > 100;

-- REPAIR 5: Standardize Submission Status Casing

-- BEFORE
SELECT submission_id, final_status FROM staging_submissions WHERE final_status = 'wrong answer' OR final_status = 'ACCEPTED';
-- CORRECTION (Standardize case formatting to match Domain Rules)
UPDATE staging_submissions SET final_status = 'Wrong Answer' WHERE final_status = 'wrong answer';
UPDATE staging_submissions SET final_status = 'Accepted' WHERE final_status = 'ACCEPTED';
-- AFTER
SELECT submission_id, final_status FROM staging_submissions WHERE final_status = 'wrong answer' OR final_status = 'ACCEPTED';