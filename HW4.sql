CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;
CREATE TABLE authors (author_id INT AUTO_INCREMENT PRIMARY KEY,author_name VARCHAR(100));

CREATE TABLE genres (genre_id INT AUTO_INCREMENT PRIMARY KEY,genre_name VARCHAR(50));

CREATE TABLE books (book_id INT AUTO_INCREMENT PRIMARY KEY,title VARCHAR(150),publication_year YEAR,author_id INT,genre_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),FOREIGN KEY (genre_id) REFERENCES genres(genre_id));

CREATE TABLE users (user_id INT AUTO_INCREMENT PRIMARY KEY,username VARCHAR(50),email VARCHAR(100));

CREATE TABLE borrowed_books (borrow_id INT AUTO_INCREMENT PRIMARY KEY,book_id INT,user_id INT,borrow_date DATE,return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),FOREIGN KEY (user_id) REFERENCES users(user_id));

INSERT INTO authors (author_name) VALUES ('George Orwell'), ('J.Rowling');
INSERT INTO genres (genre_name) VALUES ('Dystopia'), ('Fantasy');
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES ('1984', 1949, 1, 1), ('Harry Potter', 1997, 2, 2);
INSERT INTO users (username, email) VALUES ('Ivan_Petrov', 'ivan@gmail.com');
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (1, 1, '2026-06-23', '2026-06-30');
USE LibraryManagement;
SELECT * FROM authors;
SELECT COUNT(*) AS total_rows_count
FROM (
SELECT product_id
    FROM order_details
    GROUP BY product_id
    HAVING AVG(quantity) > 21
) AS filtered_results;
SELECT books.title, authors.author_name 
FROM books 
JOIN authors ON books.author_id = authors.author_id;

SELECT users.username, books.title, borrowed_books.borrow_date
FROM borrowed_books
JOIN users ON borrowed_books.user_id = users.user_id
JOIN books ON borrowed_books.book_id = books.book_id;
SELECT books.title
FROM books
LEFT JOIN borrowed_books ON books.book_id = borrowed_books.book_id
WHERE borrowed_books.borrow_id IS NULL;
SELECT books.title
FROM books
INNER JOIN borrowed_books ON books.book_id = borrowed_books.book_id
WHERE borrowed_books.borrow_id IS NULL;

USE csv_dataset;

SELECT * FROM employees 
WHERE employee_id > 3 AND employee_id <= 10;
SELECT product_id, AVG(quantity) AS avg_quantity, COUNT(*) AS row_count
FROM order_details
GROUP BY product_id
HAVING AVG(quantity) > 21
ORDER BY row_count DESC
LIMIT 4 OFFSET 1;
