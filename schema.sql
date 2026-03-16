CREATE DATABASE IF NOT EXISTS userdb;
USE userdb;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS students (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    marks INT
);

INSERT INTO students (id, name, marks)
VALUES
    (101, 'Alice', 88),
    (102, 'Bob', 76),
    (103, 'Charlie', 92)
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    marks = VALUES(marks);

CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    price DOUBLE,
    stock INT
);

INSERT INTO products (id, name, price, stock)
VALUES
    (1, 'Keyboard', 899.00, 32),
    (2, 'Mouse', 499.00, 58),
    (3, 'Monitor', 12499.00, 10)
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    price = VALUES(price),
    stock = VALUES(stock);

CREATE TABLE IF NOT EXISTS login_users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE,
    password VARCHAR(50)
);

INSERT INTO login_users (id, username, password)
VALUES
    (1, 'admin', 'admin123'),
    (2, 'student', 'student123')
ON DUPLICATE KEY UPDATE
    username = VALUES(username),
    password = VALUES(password);