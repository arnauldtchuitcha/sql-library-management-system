# Library Management System (SQL)

Design and querying of a **relational database** for a library: 6 linked tables, primary and foreign keys, CRUD operations and reporting queries in **MySQL**.

## Data model
`books` · `members` · `employees` · `branch` · `issued_status` · `return_status`, connected by foreign keys (member, book ISBN, employee, branch, issue). The entity-relationship diagram is in `model/library_data_model.mwb` (MySQL Workbench).

<!-- ERD screenshot to add: images/data_model.png -->

## Approach
1. **Database design**: `CREATE TABLE`, data types, primary and foreign keys.
2. **CRUD**: insert a new book, update a member's address, delete an issue record.
3. **Reporting queries**: books issued by an employee, members with more than one loan, rental income by category, members registered in the last 180 days, employees with their branch manager (self-join), books not yet returned, overdue books (more than 30 days).
4. **Summary tables with CTAS**: loans per book, books above a price threshold, active members.

## SQL skills shown
Database design · Primary and foreign keys · `INSERT` / `UPDATE` / `DELETE` · Joins (inner, left, self-join) · `GROUP BY` / `HAVING` · CTAS · Date calculations

## Files
| Path | Content |
| --- | --- |
| `data/` | 6 CSV files, one per table |
| `sql/library_management.sql` | Table creation, keys and queries |
| `model/library_data_model.mwb` | Data model (MySQL Workbench) |

---
**Arnauld Tchuitcha** · Data & Reporting Analyst (Excel · Power BI · SQL · Python)
[More projects on my GitHub profile](https://github.com/arnauldtchuitcha)
