-- Run this in MySQL Workbench to create the database and table

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    course VARCHAR(100) NOT NULL
);

-- Sample data
INSERT INTO students (name, email, course) VALUES
    ('Alice Johnson', 'alice@example.com', 'Computer Science'),
    ('Bob Smith', 'bob@example.com', 'Mathematics'),
    ('Charlie Brown', 'charlie@example.com', 'Physics');
