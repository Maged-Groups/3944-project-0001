USE library_management;

-- Test Case 1: Add a new book and confirm in SELECT
INSERT INTO books (title, isbn, description, publication_year, total_copies, available_copies, category_id)
VALUES ('Design Patterns', '978-0201633610', 'Elements of Reusable Object-Oriented Software', 1994, 3, 3, 1);

SELECT * FROM books WHERE isbn = '978-0201633610';

-- Test Case 2: Try to add a book without a title
INSERT INTO books (title, isbn, publication_year, total_copies, available_copies, category_id)
VALUES (NULL, '978-0000000001', 2020, 2, 2, 1);

-- Test Case 3: Try to add a member with an existing email 
INSERT INTO members (full_name, email, phone_number, registration_date, membership_status)
VALUES ('Duplicate User', 'ahmed.hassan@email.com', '01099998888', '2026-12-06', 'Active');

-- Test Case 4: Try to register a book with a non-existent category 
INSERT INTO books (title, isbn, publication_year, total_copies, available_copies, category_id)
VALUES ('Ghost Category Book', '978-0000000002', 2022, 1, 1, 999);

-- Test Case 5: Try to delete a category linked to books 
DELETE FROM categories WHERE category_id = 1;

-- Test Case 6: Borrow an available book and update available_copies
SELECT book_id, title, available_copies FROM books WHERE book_id = 2;

INSERT INTO borrowings (member_id, book_id, borrow_date, expected_return_date, status)
VALUES (2, 2, '2026-12-06', '2026-12-20', 'Borrowed');

UPDATE books 
SET available_copies = available_copies - 1 
WHERE book_id = 2 AND available_copies > 0;

-- Test Case 7: Try to borrow an unavailable book 
SELECT book_id, title, available_copies FROM books WHERE book_id = 6;
UPDATE books 
SET available_copies = available_copies - 1 
WHERE book_id = 6;

-- Test Case 8: Check active borrowings count per member
SELECT member_id, COUNT(borrowing_id) AS active_borrowings
FROM borrowings
WHERE member_id = 1 AND status = 'Borrowed'
GROUP BY member_id;

-- Test Case 9: Return a book and confirm data and available_copies are updated
UPDATE borrowings 
SET actual_return_date = '2026-12-08', status = 'Returned'
WHERE borrowing_id = 6 AND status = 'Borrowed';

UPDATE books 
SET available_copies = available_copies + 1 
WHERE book_id = 1;

-- Confirm updated borrowing record and book copies
SELECT * FROM borrowings WHERE borrowing_id = 6;
SELECT book_id, title, available_copies FROM books WHERE book_id = 1;
