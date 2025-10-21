Data Insertion and Handling NULLs (Library Database)

## 📘 Overview
This task demonstrates practical SQL operations in a Library Management System.  
The objective is to handle data insertion, updates, and deletions while properly managing NULL and default values.

## Features Implemented
- `INSERT INTO` statements with intentional NULL fields.
- Use of `COALESCE` and `DEFAULT` values to replace or prevent NULLs.
- Conditional `UPDATE` and `DELETE` operations.
- Demonstration of both hard and soft deletes.
- Validation queries to confirm clean and consistent data.

## Tables
- **Authors** – Stores author details.  
- **Books** – Contains book information and author references.  
- **Members** – Holds library member data.  
- **Borrow** – Tracks book borrow activity.  
- **Return_Record** – Manages return dates and fines.

## Outcome
A well-populated, cleaned, and consistent Library database demonstrating:
- Proper NULL handling  
- Data updates with conditions  
- Safe deletions  
- Default value usage

---

Author: Devesh Kumar 
Date:  21/10/2025