# CodeJudge Database System - Part 3

This repository contains Part 3 of the Trimester 3 Graded Assignment 1. It focuses on auditing the CodeJudge dataset for data integrity issues, identifying constraint violations, and executing safe data repair operations.

## Repository Structure
* `import_validation.sql`: Queries validating row counts, distinct PKs, and NULLs.
* `integrity_audit.sql`: Queries detecting duplicate keys and orphaned foreign key records.
* `domain_rule_checks.sql`: Queries validating business rules, dates, and domain values.
* `repair_plan.md`: Documentation on how to handle the 8 specific anomalies discovered.
* `staging_repair_scripts.sql`: Safe SQL scripts using staging tables to fix 5 specific issues.
* `before_after_evidence.md`: Documentation showing the state of the data before and after the repair scripts.