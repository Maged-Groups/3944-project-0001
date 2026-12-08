USE library_management;

-- Query 1: Books and Authors
SELECT 
    b.title AS book_title, 
    a.full_name AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id
ORDER BY b.title;

-- Query 2: Books and Categories
SELECT 
    b.book_id, 
    b.title AS book_title, 
    b.isbn, 
    c.category_name
FROM books b
JOIN categories c ON b.category_id = c.category_id;

-- Query 3: Borrowing History
SELECT 
    m.full_name AS member_name,
    b.title AS book_title,
    br.borrow_date,
    br.expected_return_date,
    br.status AS borrowing_status
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
ORDER BY br.borrow_date DESC;

-- Query 4: Active Borrowings
SELECT 
    br.borrowing_id,
    b.book_id,
    b.title AS book_title,
    b.isbn,
    m.member_id,
    m.full_name AS member_name,
    m.email,
    m.phone_number,
    br.borrow_date,
    br.expected_return_date
FROM borrowings br
JOIN books b ON br.book_id = b.book_id
JOIN members m ON br.member_id = m.member_id
WHERE br.status = 'Borrowed';

-- Query 5: Books Count Per Category
SELECT 
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM categories c
LEFT JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;

-- Query 6: Most Borrowed Books
SELECT 
    b.book_id,
    b.title AS book_title,
    COUNT(br.borrowing_id) AS times_borrowed
FROM books b
LEFT JOIN borrowings br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC;

-- Query 7: Members Borrowing Statistics
SELECT 
    m.member_id,
    m.full_name AS member_name,
    COUNT(br.borrowing_id) AS total_borrowings
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.full_name
ORDER BY total_borrowings DESC;

-- Query 8: Authors and Their Books
SELECT 
    a.author_id,
    a.full_name AS author_name,
    COUNT(ba.book_id) AS total_books
FROM authors a
LEFT JOIN book_authors ba ON a.author_id = ba.author_id
GROUP BY a.author_id, a.full_name
ORDER BY total_books DESC;

-- Query 9: Members with More Than Two Borrowings
SELECT 
    m.member_id,
    m.full_name AS member_name,
    COUNT(br.borrowing_id) AS total_borrowings
FROM members m
JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(br.borrowing_id) > 2;

-- Query 10: Available Books
SELECT 
    book_id,
    title,
    isbn,
    publication_year,
    available_copies,
    total_copies
FROM books
WHERE available_copies > 0;
