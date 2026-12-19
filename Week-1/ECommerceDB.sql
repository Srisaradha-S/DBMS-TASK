CREATE DATABASE ECommerceDB;
USE ECommerceDB;
SHOW DATABASES;
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(255),
    City VARCHAR(50),
    Registration_Date DATE
);
SELECT * FROM Customer;
DESCRIBE Customer;
INSERT INTO Customer
(Customer_ID, Customer_Name, Email, Phone, Address, City, Registration_Date)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', '9876543210', 'Anna Nagar', 'Chennai', '2026-01-10'),
(2, 'Priya Devi', 'priya@gmail.com', '9876543211', 'Gandhipuram', 'Coimbatore', '2026-01-12'),
(3, 'Karthik Raj', 'karthik@gmail.com', '9876543212', 'KK Nagar', 'Chennai', '2026-01-15'),
(4, 'Divya Sri', 'divya@gmail.com', '9876543213', 'Town Hall', 'Madurai', '2026-01-18'),
(5, 'Vijay Anand', 'vijay@gmail.com', '9876543214', 'RS Puram', 'Coimbatore', '2026-01-20'),
(6, 'Meena Lakshmi', 'meena@gmail.com', '9876543215', 'Adyar', 'Chennai', '2026-01-22'),
(7, 'Rahul Kumar', 'rahul@gmail.com', '9876543216', 'Salem Main Road', 'Salem', '2026-01-25'),
(8, 'Sneha Rani', 'sneha@gmail.com', '9876543217', 'Thillai Nagar', 'Trichy', '2026-01-27'),
(9, 'Suresh Babu', 'suresh@gmail.com', '9876543218', 'Nehru Street', 'Erode', '2026-01-29'),
(10, 'Anitha Devi', 'anitha@gmail.com', '9876543219', 'Tambaram', 'Chennai', '2026-02-01');
SELECT * FROM Customer;
select * from Customer where City = 'Chennai';
UPDATE Customer SET Phone = '9000012345' WHERE Customer_ID = 1;
SELECT * FROM Customer WHERE Customer_ID = 1;
DELETE FROM Customer WHERE Customer_ID = 10;
SELECT * FROM Customer;