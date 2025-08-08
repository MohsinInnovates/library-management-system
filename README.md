# Library Management System

This repository contains the database design and SQL script for a simple library management system. The goal of this project is to organize books, members, and their borrowing records for a small-scale library.

Database Schema (ER Diagram)
Below is the Entity-Relationship Diagram (ERD) that visually represents the database structure and the relationships between the tables.

Tables
The database consists of the following three tables:

1. books
* `book_id`: The unique ID for each book (Primary Key)
* `Title`: The title of the book
* `Author`: The name of the author
* `Publication_year`: The year the book was published
* `Status`: The current status of the book (e.g., 'available', 'borrowed')

2. members
* `member_id`: The unique ID for each member (Primary Key)
* `member_name`: The name of the member
* `email`: The email address of the member
* `phone_number`: The phone number of the member
* `joining_date`: The date the member joined the library

3. borrowing_records
* `record_id`: The unique ID for each borrowing record (Primary Key)
* `book_id`: The ID of the book being borrowed (Foreign Key)
* `member_id`: The ID of the member who borrowed the book (Foreign Key)
* `borrowing_date`: The date the book was borrowed
* `due_date`: The final date by which the book must be returned
* `return_date`: The date the book was returned

SQL Script
This repository includes a complete SQL script file named **`library_management_system.sql`**. You can run this script in MySQL Workbench to create the entire database, including all tables and sample data, in a single step.
