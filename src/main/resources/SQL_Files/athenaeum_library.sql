CREATE DATABASE IF NOT EXISTS athenaeum_library;

USE athenaeum_library;

CREATE TABLE IF NOT EXISTS users (
                                     user_id INT AUTO_INCREMENT PRIMARY KEY,
                                     username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
    );

CREATE TABLE IF NOT EXISTS books (
                                     book_id INT AUTO_INCREMENT PRIMARY KEY,
                                     title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    isbn VARCHAR(20) UNIQUE,
    quantity INT NOT NULL DEFAULT 1,
    available_quantity INT NOT NULL DEFAULT 1
    );

CREATE TABLE IF NOT EXISTS members (
                                       member_id INT AUTO_INCREMENT PRIMARY KEY,
                                       member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(255),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE IF NOT EXISTS borrowings (
                                          borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
                                          book_id INT NOT NULL,
                                          member_id INT NOT NULL,
                                          issue_date DATE NOT NULL,
                                          due_date DATE NOT NULL,
                                          return_date DATE,
                                          status VARCHAR(20) NOT NULL DEFAULT 'Borrowed',

    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
    );

INSERT INTO users (username, password)
VALUES ('admin', 'admin123')
    ON DUPLICATE KEY UPDATE username = username;

INSERT INTO books (title, author, category, isbn, quantity, available_quantity)
VALUES
    ('Java Programming', 'Herbert Schildt', 'Programming', '9781260440232', 5, 5),
    ('Clean Code', 'Robert C. Martin', 'Software Engineering', '9780132350884', 3, 3),
    ('The Alchemist', 'Paulo Coelho', 'Fiction', '9780061122415', 4, 4);

INSERT INTO members (member_name, email, phone, address)
VALUES
    ('John Smith', 'john@example.com', '0771234567', 'Colombo'),
    ('Sarah Wilson', 'sarah@example.com', '0719876543', 'Kandy');