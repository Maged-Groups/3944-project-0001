# Library Management System (MySQL)

## Project Overview
A relational database design and implementation for a small library using **MySQL**. The system manages books, categories, authors, library members, and borrowing/returning operations while enforcing data integrity using primary keys, foreign keys, and constraints.

## Folder Structure
- `Documentation/`
  - `01_requirements_analysis.pdf`: Entities, attributes, relationships, and business rules.
  - `02_library_erd.png`: Entity-Relationship Diagram (ERD).
- `SQL/`
  - `01&02_create_database&tables.sql`: Creates the `library_management` database & all tables with primary keys, foreign keys, and constraints.
  - `03_insert_sample_data.sql`: Populates initial sample data for testing.
  - `04_to_07_CRUD_queries.sql`: Basic `CRUD` operations (INSERT- SELECT- UPDATE- DELETE).
  - `08_advanced_queries.sql`: 9 analytical and reporting queries using `JOIN`, `GROUP BY`, and `HAVING`.
  - `09_testing.sql`: Validation test cases verifying constraints and business rules.

## How to Run the Project
1. Open **MySQL Workbench** (or any MySQL client) and connect to your local MySQL server.
2. Execute the SQL scripts inside the `SQL/` folder **strictly in numerical order** from `01` to `08`.
3. Run `09_testing.sql` statement by statement (`Ctrl + Enter`) to observe both valid operations and expected constraint error validations.

## Design Notes & Business Rules
- **Many-to-Many Resolution:** The relationship between `books` and `authors` is resolved using the `book_authors` junction table.
- **Manual Copy Updates & Borrowing Limits:** Per project scope (no triggers, procedures, or procedural logic), `available_copies` is updated via `UPDATE` statements alongside `borrowings` inserts/updates, and the 3-book active borrowing limit per member is checked via `SELECT` queries before inserting new borrowings.
