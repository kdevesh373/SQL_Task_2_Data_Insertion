DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(50),
    published_year INT,
    author_id INT,
    price DECIMAL(8,2) DEFAULT 0.00,
    available_copies INT DEFAULT 1,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT,
    join_date DATE DEFAULT (CURRENT_DATE),
    is_active TINYINT(1) DEFAULT 1
);
CREATE TABLE Borrow (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE NOT NULL,
    due_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
CREATE TABLE Return_Record (
    return_id INT AUTO_INCREMENT PRIMARY KEY,
    borrow_id INT,
    return_date DATE,
    fine DECIMAL(8,2),
    FOREIGN KEY (borrow_id) REFERENCES Borrow(borrow_id)
);
INSERT INTO Authors (name, country)
VALUES 
('J.K. Rowling', 'United Kingdom'),
('George Orwell', 'United Kingdom'),
('R.K. Narayan', 'India'),
('Unknown Author', NULL);
INSERT INTO Books (title, genre, published_year, author_id, price, available_copies)
VALUES 
('Harry Potter', 'Fantasy', 1997, 1, 799.00, 5),
('1984', 'Dystopian', 1949, 2, 499.00, 3),
('Malgudi Days', 'Fiction', NULL, 3, NULL, 4), 
('Untitled Book', NULL, NULL, 4, 299.00, 2); 
INSERT INTO Members (name, email, phone, address)
VALUES 
('Amit Sharma', 'amit@example.com', '9998877665', 'Delhi'),
('Neha Verma', NULL, NULL, 'Mumbai'),   
('John Carter', 'johnc@example.com', '9876543210', NULL);
INSERT INTO Borrow (member_id, book_id, borrow_date, due_date)
VALUES
(1, 1, '2025-10-01', '2025-10-15'),
(2, 2, '2025-10-05', NULL),  
(3, 3, '2025-10-10', NULL);
INSERT INTO Return_Record (borrow_id, return_date, fine)
VALUES
(1, '2025-10-16', 50.00),
(2, NULL, NULL);
SELECT * FROM Books WHERE price IS NULL OR published_year IS NULL;
SELECT * FROM Members WHERE email IS NULL OR phone IS NULL;
SELECT * FROM Borrow WHERE due_date IS NULL;
SELECT * FROM Return_Record WHERE return_date IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE Books
SET price = COALESCE(price, 350.00)
WHERE price IS NULL;
UPDATE Books
SET published_year = COALESCE(published_year, 2000)
WHERE published_year IS NULL;
UPDATE Members
SET email = COALESCE(email, CONCAT(LOWER(REPLACE(name, ' ', '')), '@library.com')),
    phone = COALESCE(phone, 'N/A')
WHERE email IS NULL OR phone IS NULL;
UPDATE Borrow
SET due_date = DATE_ADD(borrow_date, INTERVAL 15 DAY)
WHERE due_date IS NULL;
UPDATE Books b
JOIN Borrow br ON b.book_id = br.book_id
SET b.available_copies = b.available_copies - 1
WHERE br.borrow_id IN (1,2,3);
UPDATE Members
SET is_active = 0
WHERE join_date < DATE_SUB(CURDATE(), INTERVAL 2 YEAR);
UPDATE Books
SET price = price * 1.10
WHERE genre = 'Fiction';
DELETE FROM Books
WHERE author_id IS NULL;
UPDATE Members
SET is_active = 0
WHERE name = 'Neha Verma';
SELECT * FROM Authors;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Borrow;
SELECT * FROM Return_Record;
SELECT 'Books.price' AS column_name, COUNT(*) AS null_count FROM Books WHERE price IS NULL
UNION ALL
SELECT 'Members.email', COUNT(*) FROM Members WHERE email IS NULL
UNION ALL
SELECT 'Return_Record.return_date', COUNT(*) FROM Return_Record WHERE return_date IS NULL;
SELECT 
    m.name AS member_name,
    b.title AS book_title,
    br.borrow_date,
    br.due_date,
    rr.return_date,
    rr.fine
FROM Borrow br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id
LEFT JOIN Return_Record rr ON br.borrow_id = rr.borrow_id
ORDER BY br.borrow_date;