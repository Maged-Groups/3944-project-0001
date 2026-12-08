-- 1. CREATE (INSERT)
INSERT INTO categories (category_name, description) VALUES ('Art', 'Painting, sculpture, and architecture');
INSERT INTO authors (full_name, date_of_birth, nationality) VALUES ('Walter Isaacson', '1952-05-20', 'American');
INSERT INTO books (title, isbn, publication_year, total_copies, available_copies, category_id) 
VALUES ('Steve Jobs', '978-1451648539', 2011, 3, 3, 3);
INSERT INTO book_authors (book_id, author_id) VALUES (11, 7);
INSERT INTO members (full_name, email, phone_number, address) 
VALUES ('Hany Samy', 'hany.samy@email.com', '01099990000', 'Cairo, Egypt');
INSERT INTO borrowings (member_id, book_id, borrow_date, expected_return_date, status)
VALUES (8, 8, '2026-12-06', '2026-12-20', 'Borrowed');
UPDATE books SET available_copies = available_copies - 1 WHERE book_id = 8 AND available_copies > 0;

-- 2. READ (SELECT)
SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM authors;
SELECT * FROM categories;
SELECT * FROM borrowings;

-- 3. UPDATE
UPDATE books SET total_copies = 5, available_copies = 4 WHERE book_id = 1;
UPDATE members SET phone_number = '01112223334', address = 'New Cairo, Egypt' WHERE member_id = 1;
UPDATE categories SET category_name = 'Software & Programming' WHERE category_id = 1;
UPDATE members SET membership_status = 'Active' WHERE member_id = 5;
UPDATE borrowings 
SET actual_return_date = '2026-12-06', status = 'Returned' 
WHERE borrowing_id = 6 AND status = 'Borrowed';
UPDATE books SET available_copies = available_copies + 1 WHERE book_id = 1;

-- 4. DELETE
-- Delete unused category (Art)
DELETE FROM categories 
WHERE category_id NOT IN (SELECT DISTINCT category_id FROM books);

-- Delete a book not linked to borrowing records (must remove its book_authors link first)
DELETE FROM book_authors WHERE book_id = 11;
DELETE FROM books WHERE book_id = 11 AND book_id NOT IN (SELECT DISTINCT book_id FROM borrowings);

-- Delete an author with no books linked
DELETE FROM authors WHERE author_id = 7 AND author_id NOT IN (SELECT DISTINCT author_id FROM book_authors);

-- Delete a member with no borrowing records 
DELETE FROM members WHERE member_id = 5 AND member_id NOT IN (SELECT DISTINCT member_id FROM borrowings);
