-- TASK 4: DOMAIN AND RULE VALIDATION

-- 1. Negative scores or scores > 100
SELECT submission_id, score 
FROM submissions 
WHERE score < 0 OR score > 100;

-- 2. Invalid difficulty values
SELECT problem_id, difficulty 
FROM problems 
WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');

-- 3. Invalid submission statuses
SELECT submission_id, final_status 
FROM submissions 
WHERE final_status NOT IN ('Accepted', 'Wrong Answer', 'Time Limit Exceeded', 'Compilation Error', 'Runtime Error');

-- 4. End time before start time in contests
SELECT contest_id, start_time, end_time 
FROM contests 
WHERE end_time <= start_time;

-- 5. Submission timestamp before enrollment date
SELECT sub.submission_id, sub.submission_time, s.enrollment_date 
FROM submissions sub
JOIN students s ON sub.student_id = s.student_id
WHERE sub.submission_time < s.enrollment_date;

-- 6. Plagiarism similarity score out of bounds
SELECT flag_id, similarity_score 
FROM plagiarism_flags 
WHERE similarity_score < 0 OR similarity_score > 100;