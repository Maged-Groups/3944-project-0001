CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

-- 1. Categories Table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
)ENGINE=InnoDB;

-- 2. Books Table
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    publication_year INT,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1,
    category_id INT NOT NULL,
    CONSTRAINT fk_books_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_copies_positive CHECK (total_copies >= 0 AND available_copies >= 0 AND available_copies <= total_copies)
)ENGINE=InnoDB;

-- 3. Authors Table
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    date_of_birth DATE,
    nationality VARCHAR(100)
)ENGINE=InnoDB;

-- 4. Book_Authors Junction Table (Many-to-Many)
CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    CONSTRAINT fk_ba_book FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_ba_author FOREIGN KEY (author_id) REFERENCES authors(author_id)
)ENGINE=InnoDB;

-- 5. Members Table
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(20) NOT NULL,
    registration_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    address VARCHAR(255),
    membership_status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CONSTRAINT chk_member_status CHECK (membership_status IN ('Active', 'Inactive'))
)ENGINE=InnoDB;

-- 6. Borrowings Table
CREATE TABLE borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    expected_return_date DATE NOT NULL,
    actual_return_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'Borrowed',
    CONSTRAINT fk_borrow_member FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_borrow_book FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT chk_borrow_status CHECK (status IN ('Borrowed', 'Returned')),
    CONSTRAINT chk_return_after_borrow CHECK (expected_return_date > borrow_date)
)ENGINE=InnoDB;
