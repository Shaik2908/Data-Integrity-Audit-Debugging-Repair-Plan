# Data Integrity Repair Plan

Based on the audit queries, here is the repair plan for 8 specific data anomalies found in the dataset.

| ID / Issue | Anomaly Discovered | Proposed Repair Action | Justification |
| :--- | :--- | :--- | :--- |
| **1. Submission ID 1042** | `score` is `-15` (Negative Score). 
| **Correct the value** to `0`. | System glitch likely stored negative instead of 0. Scores cannot be logically negative on CodeJudge. |

| **2. Student ID 88** | `email` is blank/NULL. | **Move to rejected/staging table.** | Email is a required candidate key for user login and communication. Record is invalid without it. |

| **3. Problem ID 55** | `difficulty` is logged as `'SuperHard'`. | **Correct the value** to `'Hard'`. | 'SuperHard' violates the domain constraint ('Easy', 'Medium', 'Hard'). |

| **4. Contest ID 3** | `end_time` is before `start_time` (e.g., 2023-10-10 vs 2023-10-09). | **Ask for manual verification.** | We cannot assume which date is correct (start was delayed or end was typed wrong). Needs admin review. |

| **5. Enrollment (12, 101)** | Student 12 does not exist in `students` table (Orphaned FK). | **Delete the record.** | An enrollment record is useless and breaks referential integrity if the student doesn't exist. |

| **6. Submission ID 2005** | `final_status` is `'Pending'` but submission is 6 months old. | **Leave unchanged with justification.** | It may be a valid edge case where an auto-grader crashed and the submission requires a manual `regrade_request`. |

| **7. Student IDs (105, 106)** | Both students have the exact same `email` address. | **Ask for manual verification.** | One might be a duplicate account, or siblings using one email. Merging them automatically is dangerous. |

| **8. Plagiarism Flag 12** | `similarity_score` is `150`. | **Correct the value** to `100`. | Plagiarism scores are percentages. A score of 150 is likely a calculation bug exceeding the 100% cap. |