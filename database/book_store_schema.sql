-- Book Store Management System Database Schema
-- Version: 1.0

-- 1. Authors Table
CREATE TABLE IF NOT EXISTS Authors (
    Author_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100),
    Country VARCHAR(50),
    Birth_Year INTEGER
);

-- 2. Books Table
CREATE TABLE IF NOT EXISTS Books (
    Book_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Title VARCHAR(200),
    Genre VARCHAR(50),
    Price DECIMAL(10, 2),
    Stock_Quantity INTEGER,
    Author_ID INTEGER,
    FOREIGN KEY (Author_ID) REFERENCES Authors(Author_ID)
);

-- 3. Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    Customer_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Join_Date DATE
);

-- 4. Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    Order_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Order_Date DATE,
    Total_Amount DECIMAL(10, 2),
    Customer_ID INTEGER,
    Book_ID INTEGER,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Book_ID) REFERENCES Books(Book_ID)
);

-- Sample Data
INSERT OR IGNORE INTO Authors (Author_ID, Name, Country, Birth_Year) VALUES (1, 'J.K. Rowling', 'United Kingdom', 1965);
INSERT OR IGNORE INTO Authors (Author_ID, Name, Country, Birth_Year) VALUES (2, 'George R.R. Martin', 'United States', 1948);
INSERT OR IGNORE INTO Authors (Author_ID, Name, Country, Birth_Year) VALUES (3, 'Agatha Christie', 'United Kingdom', 1890);

INSERT OR IGNORE INTO Books (Book_ID, Title, Genre, Price, Stock_Quantity, Author_ID) VALUES (101, 'Harry Potter and the Sorcerer''s Stone', 'Fantasy', 19.99, 50, 1);
INSERT OR IGNORE INTO Books (Book_ID, Title, Genre, Price, Stock_Quantity, Author_ID) VALUES (102, 'A Game of Thrones', 'Fantasy', 24.99, 30, 2);
INSERT OR IGNORE INTO Books (Book_ID, Title, Genre, Price, Stock_Quantity, Author_ID) VALUES (103, 'Murder on the Orient Express', 'Mystery', 14.99, 45, 3);

INSERT OR IGNORE INTO Customers (Customer_ID, Name, Email, Phone, Join_Date) VALUES (201, 'Alice Smith', 'alice@example.com', '1234567890', '2024-01-15');
INSERT OR IGNORE INTO Customers (Customer_ID, Name, Email, Phone, Join_Date) VALUES (202, 'Bob Johnson', 'bob@example.com', '0987654321', '2024-02-20');

INSERT OR IGNORE INTO Orders (Order_ID, Order_Date, Total_Amount, Customer_ID, Book_ID) VALUES (301, '2024-03-01', 19.99, 201, 101);
INSERT OR IGNORE INTO Orders (Order_ID, Order_Date, Total_Amount, Customer_ID, Book_ID) VALUES (302, '2024-03-05', 24.99, 202, 102);
