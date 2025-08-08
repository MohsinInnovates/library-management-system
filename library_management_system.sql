-- Complete Library Management System Database Script
-- This script creates the database, tables, and inserts data.

-- Create the database
CREATE DATABASE library_management_system;

-- Use this database
USE library_management_system;

-- 1. members table
-- This table contains information about library members
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(20),
    joining_date DATE
);

-- 2. books table
-- This table contains book information (as per your provided INSERT statement)
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100),
    Publication_year INT,
    Status VARCHAR(50) NOT NULL
);

-- 3. borrowing_records table
-- This table keeps a record of borrowings. The table name has been changed to 'borrowing_records'
-- for consistency, and column names are in 'snake_case'.
-- book_id and member_id are foreign keys here
CREATE TABLE borrowing_records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrowing_date DATE NOT NULL,
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 4. Insert Sample Data
-- Data for the members table (the database will set the AUTO_INCREMENT value itself, so member_id is not included)
INSERT INTO members (member_name, email, phone_number, joining_date) VALUES
('Mohsin Khan', 'mohsin.k@example.com', '0300-1234567', '2001-10-10'),
('Ali Raza', 'ali.r@example.com', '0301-2345678', '2005-12-20'),
('Ahmed Jamal', 'ahmed.j@example.com', '0302-3456789', '2009-04-04'),
('Usman Tariq', 'usman.t@example.com', '0303-4567890', '2011-03-05'),
('Sana Khan', 'sana.k@example.com', '0304-5678901', '2013-08-15'),
('Hassan Ali', 'hassan.a@example.com', '0305-6789012', '2015-06-25'),
('Maria Faisal', 'maria.f@example.com', '0306-7890123', '2017-02-18'),
('Fahad Mehmood', 'fahad.m@example.com', '0307-8901234', '2019-11-21'),
('Saba Irfan', 'saba.i@example.com', '0308-9012345', '2021-09-01'),
('Omar Jamil', 'omar.j@example.com', '0309-0123456', '2023-05-10');

-- Data for the books table (the database will set the AUTO_INCREMENT value itself, so book_id is not included)
INSERT INTO books (Title, Author, Publication_year, Status) VALUES
('The Alchemist', 'Paulo Coelho', 1988, 'available'),
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, 'borrowed'),
('To Kill a Mockingbird', 'Harper Lee', 1960, 'available'),
('1984', 'George Orwell', 1949, 'available'),
('Pride and Prejudice', 'Jane Austen', 1813, 'borrowed'),
('The Hobbit', 'J.R.R. Tolkien', 1937, 'available'),
('The Catcher in the Rye', 'J.D. Salinger', 1951, 'available'),
('The Lord of the Rings', 'J.R.R. Tolkien', 1954, 'available'),
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 1997, 'borrowed'),
('The Diary of a Young Girl', 'Anne Frank', 1947, 'available');

-- Data for the borrowing_records table (the database will set the AUTO_INCREMENT value itself, so record_id is not included)
INSERT INTO borrowing_records (book_id, member_id, borrowing_date, due_date, return_date) VALUES
(1, 1, '2024-07-01', '2024-07-15', '2024-07-14'),
(2, 2, '2024-07-03', '2024-07-17', '2024-07-17'),
(3, 3, '2024-07-05', '2024-07-19', '2024-07-19'),
(4, 4, '2024-07-07', '2024-07-21', '2024-07-20'),
(5, 5, '2024-07-09', '2024-07-23', NULL), -- Book 5 is currently borrowed
(6, 6, '2024-07-10', '2024-07-24', '2024-07-22'),
(7, 7, '2024-07-12', '2024-07-26', NULL), -- Book 7 is currently borrowed
(8, 8, '2024-07-14', '2024-07-28', '2024-07-27'),
(9, 9, '2024-07-16', '2024-07-30', NULL), -- Book 9 is currently borrowed
(10, 10, '2024-07-18', '2024-08-01', '2024-07-31');

-- SELECT statements to verify the data
SELECT * FROM members;
SELECT * FROM books;
SELECT * FROM borrowing_records;
