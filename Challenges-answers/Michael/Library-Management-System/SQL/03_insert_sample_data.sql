-- Insert Categories (5)
INSERT INTO categories (category_name, description) VALUES
('Programming', 'Software development, algorithms, and computer science'),
('Science', 'Physics, biology, astronomy, and general sciences'),
('History', 'World history, ancient civilizations, and biographies'),
('Literature', 'Classic novels, poetry, and modern fiction'),
('Business', 'Management, finance, entrepreneurship, and economics');

-- Insert Authors (6)
INSERT INTO authors (full_name, date_of_birth, nationality) VALUES
('Robert C. Martin', '1952-12-05', 'American'),
('Andrew Hunt', '1964-01-01', 'American'),
('David Thomas', '1956-08-12', 'British'),
('Stephen Hawking', '1942-01-08', 'British'),
('Will Durant', '1885-11-05', 'American'),
('George Orwell', '1903-06-25', 'British');

-- Insert Books (10)
-- Note: Book 6 has 0 available_copies (currently unavailable)
INSERT INTO books (title, isbn, description, publication_year, total_copies, available_copies, category_id) VALUES
('Clean Code', '978-0132350884', 'A Handbook of Agile Software Craftsmanship', 2008, 4, 3, 1),
('The Clean Coder', '978-0137081073', 'A Code of Conduct for Professional Programmers', 2011, 3, 3, 1),
('The Pragmatic Programmer', '978-0201616224', 'Your Journey to Mastery', 1999, 5, 4, 1),
('A Brief History of Time', '978-0553380163', 'From the Big Bang to Black Holes', 1988, 3, 2, 2),
('The Grand Design', '978-0553805376', 'New answers to the ultimate questions of life', 2010, 2, 2, 2),
('The Story of Civilization', '978-1567310238', 'Comprehensive history of Western and Eastern civilizations', 1935, 2, 0, 3),
('The Lessons of History', '978-1439149959', 'Summary of major themes and patterns in world history', 1968, 3, 3, 3),
('1984', '978-0451524935', 'Dystopian social science fiction novel', 1949, 6, 5, 4),
('Animal Farm', '978-0451526342', 'Allegorical novella', 1945, 4, 4, 4),
('Zero to One', '978-0804139298', 'Notes on Startups, or How to Build the Future', 2014, 3, 3, 5);

-- Link Books & Authors (Includes multiple authors per book & multiple books per author)
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1), -- Clean Code -> Robert C. Martin
(2, 1), -- The Clean Coder -> Robert C. Martin
(3, 2), -- The Pragmatic Programmer -> Andrew Hunt
(3, 3), -- The Pragmatic Programmer -> David Thomas (2 authors for 1 book)
(4, 4), -- A Brief History of Time -> Stephen Hawking
(5, 4), -- The Grand Design -> Stephen Hawking
(6, 5), -- The Story of Civilization -> Will Durant
(7, 5), -- The Lessons of History -> Will Durant
(8, 6), -- 1984 -> George Orwell
(9, 6), -- Animal Farm -> George Orwell
(10, 2); -- Zero to One (Sample extra link)

-- Insert Members (8)
INSERT INTO members (full_name, email, phone_number, registration_date, address, membership_status) VALUES
('Ahmed Hassan', 'ahmed.hassan@email.com', '01011112222', '2025-01-10', 'Cairo, Egypt', 'Active'),
('Sara Mohamed', 'sara.mohamed@email.com', '01022223333', '2025-01-15', 'Alexandria, Egypt', 'Active'),
('Omar Khaled', 'omar.khaled@email.com', '01033334444', '2025-02-01', 'Giza, Egypt', 'Active'),
('Mona Ali', 'mona.ali@email.com', '01044445555', '2025-02-10', 'Alexandria, Egypt', 'Active'),
('Youssef Ibrahim', 'youssef.ibrahim@email.com', '01055556666', '2025-02-20', 'Mansoura, Egypt', 'Inactive'),
('Nourhan Adel', 'nourhan.adel@email.com', '01066667777', '2025-03-05', 'Cairo, Egypt', 'Active'),
('Karim Tarek', 'karim.tarek@email.com', '01077778888', '2025-03-12', 'Tanta, Egypt', 'Active'),
('Salma Mahmoud', 'salma.mahmoud@email.com', '01088889999', '2025-03-20', 'Alexandria, Egypt', 'Active');

-- Insert Borrowing Records (10: 5 Returned, 5 Borrowed)
INSERT INTO borrowings (member_id, book_id, borrow_date, expected_return_date, actual_return_date, status) VALUES
-- Returned Records
(1, 1, '2026-01-05', '2026-01-19', '2026-01-18', 'Returned'),
(1, 4, '2026-02-01', '2026-02-15', '2026-02-14', 'Returned'),
(2, 8, '2026-02-10', '2026-02-24', '2026-02-22', 'Returned'),
(3, 3, '2026-03-01', '2026-03-15', '2026-03-15', 'Returned'),
(4, 9, '2026-04-01', '2026-04-15', '2026-04-12', 'Returned'),
-- Active Borrowed Records (Matches available_copies reductions)
(1, 1, '2026-11-25', '2026-12-09', NULL, 'Borrowed'), -- Book 1: 4 -> 3
(2, 3, '2026-11-28', '2026-12-12', NULL, 'Borrowed'), -- Book 3: 5 -> 4
(3, 4, '2026-12-01', '2026-12-15', NULL, 'Borrowed'), -- Book 4: 3 -> 2
(6, 6, '2026-12-02', '2026-12-16', NULL, 'Borrowed'), -- Book 6: 2 -> 1
(7, 6, '2026-12-03', '2026-12-17', NULL, 'Borrowed'); -- Book 6: 1 -> 0 (Unavailable)
