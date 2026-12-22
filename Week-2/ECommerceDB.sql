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
CREATE TABLE Category (
    Category_ID INT PRIMARY KEY,
    Category_Name VARCHAR(100) NOT NULL UNIQUE,
    Description VARCHAR(255)
);
select*from Category;
CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Category_ID INT NOT NULL,
    Price DECIMAL(10,2) CHECK (Price > 0),
    Stock_Quantity INT CHECK (Stock_Quantity >= 0),

    FOREIGN KEY (Category_ID)
    REFERENCES Category(Category_ID)
);
select*from Product;
SHOW TABLES;
INSERT INTO Category(Category_ID, Category_Name, Description)VALUES
(1, 'Electronics', 'Electronic devices and gadgets'),
(2, 'Clothing', 'Clothes and fashion accessories'),
(3, 'Books', 'Educational and general books'),
(4, 'Home Appliances', 'Household electrical appliances');
select*from Category;
INSERT INTO Product(Product_ID, Product_Name, Category_ID, Price, Stock_Quantity)VALUES
(101, 'Laptop', 1, 55000, 20),
(102, 'Mobile Phone', 1, 20000, 35),
(103, 'Headphones', 1, 2000, 50),
(104, 'Smart Watch', 1, 5000, 25),
(105, 'Shoes', 2, 2500, 50),
(106, 'T-Shirt', 2, 800, 100),
(107, 'Jeans', 2, 1800, 40),
(108, 'Java Programming Book', 3, 600, 30),
(109, 'Python Programming Book', 3, 750, 25),
(110, 'Washing Machine', 4, 25000, 15);
select*from Product;
INSERT INTO Product(Product_ID, Product_Name, Category_ID, Price, Stock_Quantity)VALUES(111, 'Bluetooth Speaker', 1, 3000, 40);
select*from Product;
UPDATE Product SET Price = 60000 WHERE Product_ID = 101;
UPDATE Product SET Stock_Quantity = Stock_Quantity + 10 WHERE Product_ID = 101;
SELECT * FROM Product WHERE Product_ID = 101;
DELETE FROM Product WHERE Product_ID = 104;
select * from Product;
SELECT Product.Product_ID,
    Product.Product_Name,
    Category.Category_Name,
    Product.Price,
    Product.Stock_Quantity
FROM Product INNER JOIN Category ON Product.Category_ID = Category.Category_ID;
SELECT
    Category.Category_Name,
    COUNT(Product.Product_ID) AS Total_Products
FROM Category
INNER JOIN Product
ON Category.Category_ID = Product.Category_ID
GROUP BY Category.Category_Name;
SELECT
    Category.Category_Name,
    MAX(Product.Price) AS Highest_Price
FROM Category
INNER JOIN Product
ON Category.Category_ID = Product.Category_ID
GROUP BY Category.Category_Name;
SELECT
    Category.Category_Name,
    COUNT(Product.Product_ID) AS Total_Products
FROM Category
INNER JOIN Product
ON Category.Category_ID = Product.Category_ID
GROUP BY Category.Category_Name
HAVING COUNT(Product.Product_ID) > 2;
SELECT
    Category.Category_Name,
    AVG(Product.Price) AS Average_Price
FROM Category
INNER JOIN Product
ON Category.Category_ID = Product.Category_ID
GROUP BY Category.Category_Name;