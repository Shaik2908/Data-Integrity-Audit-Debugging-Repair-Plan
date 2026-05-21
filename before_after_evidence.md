# Repair Evidence (Before & After)

This document shows the output of the database state before and after running the staging repair scripts.

### Repair 1: Fix Negative Scores
**Before:**
| submission_id | score |
| :--- | :--- |
| 1042 | -15 |
| 2088 | -5 |

**Correction Executed:** `UPDATE staging_submissions SET score = 0 WHERE score < 0;`

**After:**
| submission_id | score |
| :--- | :--- |
| (0 rows returned) | |

---

### Repair 2: Fix Invalid Difficulty
**Before:**
| problem_id | difficulty |
| :--- | :--- |
| 55 | SuperHard |
| 92 | unknown |

**Correction Executed:** `UPDATE staging_problems SET difficulty = 'Medium' WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');`

**After:**
| problem_id | difficulty |
| :--- | :--- |
| (0 rows returned) | |

---

### Repair 3: Remove Orphaned Enrollments
**Before:**
| student_id | course_id |
| :--- | :--- |
| 9999 | 101 |

**Correction Executed:** `DELETE e FROM staging_enrollments... WHERE s.student_id IS NULL;`

**After:**
| student_id | course_id |
| :--- | :--- |
| (0 rows returned) | |

---

### Repair 4: Fix Plagiarism Scores > 100
**Before:**
| flag_id | similarity_score |
| :--- | :--- |
| 12 | 150.00 |

**Correction Executed:** `UPDATE staging_plagiarism_flags SET similarity_score = 100 WHERE similarity_score > 100;`

**After:**
| flag_id | similarity_score |
| :--- | :--- |
| (0 rows returned) | |

---

### Repair 5: Standardize Submission Status Casing
**Before:**
| submission_id | final_status |
| :--- | :--- |
| 450 | wrong answer |
| 451 | ACCEPTED |

**Correction Executed:** `UPDATE staging_submissions SET final_status = 'Accepted' WHERE final_status = 'ACCEPTED';...`

**After:**
| submission_id | final_status |
| :--- | :--- |
| (0 rows returned) | |