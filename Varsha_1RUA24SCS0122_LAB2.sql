DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB;
-- output
-- 	2	20:21:58	CREATE DATABASE LibraryDB	1 row(s) affected	0.016 sec
USE LibraryDB;
-- output
-- 		20:21:58	USE LibraryDB	0 row(s) affected	0.000 sec
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    published_year YEAR,
    available_copies INT,
    total_copies INT,
    genre VARCHAR(50),
    ISBN VARCHAR(20)
);
-- output
-- 	4	20:25:03	CREATE TABLE Books (
     -- book_id INT PRIMARY KEY AUTO_INCREMENT,
     -- title VARCHAR(100),
     -- author VARCHAR(50),
     -- published_year YEAR,
     -- available_copies INT,
     -- total_copies INT,
     -- genre VARCHAR(50),
     -- ISBN VARCHAR(20))	0 row(s) affected	0.047 sec

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    membership_date DATE,
    membership_type VARCHAR(20),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(100)
);
-- output
-- 	5	20:25:03	CREATE TABLE Members (
     -- member_id INT PRIMARY KEY AUTO_INCREMENT,
     -- first_name VARCHAR(50),
     -- last_name VARCHAR(50),
     -- membership_date DATE,
     -- membership_type VARCHAR(20),
     -- email VARCHAR(100),
     -- phone_number VARCHAR(20),
     -- address VARCHAR(100) )	0 row(s) affected	0.031 sec

SHOW TABLES;
-- output
-- 	6	20:25:03	SHOW TABLES	2 row(s) returned	0.016 sec / 0.000 sec
ALTER TABLE Books
-- output
-- 	7	20:25:03	ALTER TABLE Books
-- ADD CONSTRAINT chk_copies CHECK (available_copies <= total_copies)	0 row(s) affected
-- Records: 0  Duplicates: 0  Warnings: 0	0.094 sec

SHOW CREATE TABLE Books
-- output
-- 	8	20:25:03	SHOW CREATE TABLE Books	1 row(s) returned	0.000 sec / 0.000 sec
INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian', '978-0451524935');
-- output
-- 	9	20:25:03	INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
-- VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian', '978-0451524935')	1 row(s) affected	0.000 sec

SELECT * FROM Books;
-- Output
-- 3	10	20:25:03	SELECT * FROM Books
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Main St, City');
-- output
-- 	11	20:25:03	INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
--  VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Main St, City')	1 row(s) affected	0.000 sec

INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '9876543211', '456 Oak St, City');
-- output
-- 	12	20:25:03	INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
-- VALUES ('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '9876543211', '456 Oak St, City')	1 row(s) affected	0.000 sec

SELECT * FROM Members;
-- output
-- 	13	20:25:03	SELECT * FROM Members
-- LIMIT 0, 1000	2 row(s) returned	0.016 sec / 0.000 sec
-- Add 2 additional copies of '1984_The Black Swan'
-- First, find the book_id of the book
SELECT book_id, title FROM Books WHERE title = '1984_The Black Swan';
-- output
-- 	15	20:42:01	SELECT book_id, title FROM Books WHERE title = '1984_The Black Swan'
--  LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

UPDATE Books
SET available_copies = available_copies + 2, total_copies = total_copies + 2
WHERE book_id = 1;
-- output 
-- 	16	20:42:25	UPDATE Books
 SET available_copies = available_copies + 2, total_copies = total_copies + 2
-- WHERE book_id = 1	1 row(s) affected
-- Rows matched: 1  Changed: 1  Warnings: 0	0.015 sec