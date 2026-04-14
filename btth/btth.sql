CREATE DATABASE btth;
USE btth;
CREATE TABLE book (
	bookId INT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT CHECK ( quantity > 0),
    price DECIMAL(10, 2) DEFAULT '5000'
);
ALTER TABLE book 
ADD book_date DATE;
CREATE TABLE borrow_books(
	borrowId INT PRIMARY KEY,
    bookId INT,
    borrow_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (bookId) REFERENCES book(bookId)
);