CREATE DATABASE retail_analysis;

USE retail_analysis;

-- 2.1 Customers Table


CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    City VARCHAR(50),
    State VARCHAR(50),
    Registration_Date DATE
);

-- 2.2 Products Table

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock_Quantity INT
);

-- 2.3 Orders Table


CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Store_ID INT,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

-- 2.4 Order_Details Table

CREATE TABLE Order_Details (
    Order_Detail_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- 2.5 Stores Table
CREATE TABLE Stores (
    Store_ID INT PRIMARY KEY,
    Store_Name VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50)
);

SHOW TABLES;

INSERT INTO Customers
(Customer_ID, Customer_Name, Gender, City, State, Registration_Date)
VALUES
(1, 'Rahul', 'Male', 'Bengaluru', 'Karnataka', '2025-01-10'),
(2, 'Priya', 'Female', 'Mysuru', 'Karnataka', '2025-02-15'),
(3, 'Amit', 'Male', 'Mumbai', 'Maharashtra', '2025-03-20'),
(4, 'Sneha', 'Female', 'Chennai', 'Tamil Nadu', '2025-04-05'),
(5, 'Arjun', 'Male', 'Hyderabad', 'Telangana', '2025-05-12'),
(6, 'Kavya', 'Female', 'Bengaluru', 'Karnataka', '2025-06-18'),
(7, 'Rohan', 'Male', 'Pune', 'Maharashtra', '2025-07-22'),
(8, 'Ananya', 'Female', 'Mysuru', 'Karnataka', '2025-08-14'),
(9, 'Vikram', 'Male', 'Chennai', 'Tamil Nadu', '2025-09-09'),
(10, 'Meera', 'Female', 'Hyderabad', 'Telangana', '2025-10-25');


SELECT * FROM Customers;


INSERT INTO Products
(Product_ID, Product_Name, Category, Price, Stock_Quantity)
VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Mobile Phone', 'Electronics', 25000, 35),
(103, 'Headphones', 'Accessories', 2000, 50),
(104, 'Keyboard', 'Accessories', 1500, 40),
(105, 'Office Chair', 'Furniture', 8000, 15),
(106, 'Study Table', 'Furniture', 12000, 10),
(107, 'Smart Watch', 'Electronics', 5000, 25),
(108, 'Mouse', 'Accessories', 800, 60),
(109, 'Bookshelf', 'Furniture', 6500, 12),
(110, 'Tablet', 'Electronics', 30000, 18);


SELECT * FROM Products;

INSERT INTO Stores
(Store_ID, Store_Name, City, State)
VALUES
(1, 'Bengaluru Central', 'Bengaluru', 'Karnataka'),
(2, 'Mysuru Mall', 'Mysuru', 'Karnataka'),
(3, 'Mumbai Central', 'Mumbai', 'Maharashtra'),
(4, 'Chennai Plaza', 'Chennai', 'Tamil Nadu'),
(5, 'Hyderabad Mall', 'Hyderabad', 'Telangana');

SELECT * FROM Stores;

INSERT INTO Orders
(Order_ID, Customer_ID, Order_Date, Store_ID)
VALUES
(1001, 1, '2025-11-01', 1),
(1002, 2, '2025-11-03', 2),
(1003, 3, '2025-11-05', 3),
(1004, 4, '2025-11-07', 4),
(1005, 5, '2025-11-10', 5),
(1006, 6, '2025-11-12', 1),
(1007, 7, '2025-11-15', 3),
(1008, 8, '2025-11-18', 2),
(1009, 9, '2025-11-20', 4),
(1010, 10, '2025-11-25', 5);

SELECT * FROM Orders;

INSERT INTO Order_Details
(Order_Detail_ID, Order_ID, Product_ID, Quantity, Unit_Price)
VALUES
(1, 1001, 101, 1, 55000),
(2, 1001, 103, 2, 2000),
(3, 1002, 102, 1, 25000),
(4, 1002, 104, 2, 1500),
(5, 1003, 107, 2, 5000),
(6, 1003, 108, 3, 800),
(7, 1004, 105, 1, 8000),
(8, 1004, 103, 1, 2000),
(9, 1005, 106, 1, 12000),
(10, 1005, 110, 1, 30000),
(11, 1006, 102, 2, 25000),
(12, 1006, 108, 2, 800),
(13, 1007, 101, 1, 55000),
(14, 1007, 104, 1, 1500),
(15, 1008, 109, 2, 6500),
(16, 1008, 103, 2, 2000),
(17, 1009, 110, 1, 30000),
(18, 1009, 107, 1, 5000),
(19, 1010, 106, 1, 12000),
(20, 1010, 102, 1, 25000);

SELECT * FROM Order_Details;

--  BASIC DATA ANALYSIS

SELECT COUNT(*) AS Total_Customers
FROM Customers;

SELECT COUNT(*) AS Total_Products
FROM Products;

SELECT
    SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Order_Details;

SELECT
    AVG(Order_Total) AS Average_Order_Value
FROM (
    SELECT
        Order_ID,
        SUM(Quantity * Unit_Price) AS Order_Total
    FROM Order_Details
    GROUP BY Order_ID
) AS Order_Summary; 


SELECT
    Order_ID,
    SUM(Quantity * Unit_Price) AS Order_Total
FROM Order_Details
GROUP BY Order_ID
ORDER BY Order_Total DESC
LIMIT 1;



SELECT
    Order_ID,
    SUM(Quantity * Unit_Price) AS Order_Total
FROM Order_Details
GROUP BY Order_ID
ORDER BY Order_Total ASC
LIMIT 1;

SELECT
    SUM(Quantity) AS Total_Quantity_Sold
FROM Order_Details;

SELECT
    Product_Name,
    Price
FROM Products
ORDER BY Price DESC
LIMIT 1;


SELECT
    Product_Name,
    Price
FROM Products
ORDER BY Price ASC
LIMIT 1;


SELECT
    COUNT(*) AS Total_Orders
FROM Orders;


-- SALES ANALYSIS BY CATEGORY

SELECT
    p.Category,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Order_Details od
INNER JOIN Products p
    ON od.Product_ID = p.Product_ID
GROUP BY p.Category;


SELECT
    p.Product_Name,
    SUM(od.Quantity) AS Total_Quantity_Sold
FROM Order_Details od
INNER JOIN Products p
    ON od.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Total_Quantity_Sold DESC;


SELECT
    p.Product_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Order_Details od
INNER JOIN Products p
    ON od.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Total_Revenue DESC;


-- SALES ANALYSIS BY STORE


SELECT
    s.Store_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Orders o
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
INNER JOIN Stores s
    ON o.Store_ID = s.Store_ID
GROUP BY s.Store_Name
ORDER BY Total_Revenue DESC;


-- CUSTOMER SALES ANALYSIS


SELECT
    c.Customer_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Spent
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Spent DESC;


-- MONTHLY SALES ANALYSIS


SELECT
    DATE_FORMAT(o.Order_Date, '%Y-%m') AS Sales_Month,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Orders o
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
ORDER BY Sales_Month;


-- CUSTOMER SALES ANALYSIS


SELECT
    c.Customer_Name,
    COUNT(o.Order_ID) AS Total_Orders
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Orders DESC;

-- INVENTORY ANALYSIS


SELECT
    Product_Name,
    Stock_Quantity
FROM Products
WHERE Stock_Quantity < 20
ORDER BY Stock_Quantity ASC;

SELECT
    Product_Name,
    Stock_Quantity,
    CASE
        WHEN Stock_Quantity < 15 THEN 'Low Stock'
        WHEN Stock_Quantity BETWEEN 15 AND 30 THEN 'Medium Stock'
        ELSE 'High Stock'
    END AS Stock_Status
FROM Products;


SELECT
    p.Product_ID,
    p.Product_Name
FROM Products p
LEFT JOIN Order_Details od
    ON p.Product_ID = od.Product_ID
WHERE od.Product_ID IS NULL;

-- CUSTOMER ANALYSIS

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.City
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;


-- TOP CUSTOMER ANALYSIS


SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Spent
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Spent DESC
LIMIT 5;


-- SALES ANALYSIS BY CITY


SELECT
    s.City,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Orders o
INNER JOIN Stores s
    ON o.Store_ID = s.Store_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY s.City
ORDER BY Total_Revenue DESC;


-- HIGH-PERFORMING PRODUCT ANALYSIS

SELECT
    p.Product_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Products p
INNER JOIN Order_Details od
    ON p.Product_ID = od.Product_ID
GROUP BY p.Product_ID, p.Product_Name
HAVING SUM(od.Quantity * od.Unit_Price) > 20000
ORDER BY Total_Revenue DESC;

-- CATEGORY PERFORMANCE ANALYSIS


SELECT
    p.Category,
    AVG(product_sales.Total_Revenue) AS Average_Product_Revenue
FROM Products p
INNER JOIN (
    SELECT
        Product_ID,
        SUM(Quantity * Unit_Price) AS Total_Revenue
    FROM Order_Details
    GROUP BY Product_ID
) AS product_sales
    ON p.Product_ID = product_sales.Product_ID
GROUP BY p.Category;

-- HIGH-VALUE ORDER ANALYSIS

SELECT
    Order_ID,
    SUM(Quantity * Unit_Price) AS Order_Total
FROM Order_Details
GROUP BY Order_ID
HAVING SUM(Quantity * Unit_Price) > 30000
ORDER BY Order_Total DESC;

-- CUSTOMER DEMOGRAPHIC ANALYSIS


SELECT
    c.Gender,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.Gender
ORDER BY Total_Revenue DESC;


-- PRODUCT CATEGORY ANALYSIS

SELECT
    Category,
    COUNT(*) AS Total_Products
FROM Products
GROUP BY Category
ORDER BY Total_Products DESC;

-- INVENTORY VALUE ANALYSIS

SELECT
    Product_Name,
    Stock_Quantity,
    Price,
    (Stock_Quantity * Price) AS Stock_Value
FROM Products
ORDER BY Stock_Value DESC;


-- ADVANCED PRODUCT ANALYSIS


SELECT
    p.Product_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Products p
INNER JOIN Order_Details od
    ON p.Product_ID = od.Product_ID
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Total_Revenue DESC
LIMIT 1 OFFSET 1;

-- SUBQUERY ANALYSIS


SELECT
    c.Customer_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Spent
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.Customer_ID, c.Customer_Name
HAVING SUM(od.Quantity * od.Unit_Price) >
(
    SELECT AVG(Customer_Total)
    FROM (
        SELECT
            o.Customer_ID,
            SUM(od.Quantity * od.Unit_Price) AS Customer_Total
        FROM Orders o
        INNER JOIN Order_Details od
            ON o.Order_ID = od.Order_ID
        GROUP BY o.Customer_ID
    ) AS Customer_Spending
);


-- WINDOW FUNCTION ANALYSIS

SELECT
    p.Product_Name,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(od.Quantity * od.Unit_Price) DESC
    ) AS Revenue_Rank
FROM Products p
INNER JOIN Order_Details od
    ON p.Product_ID = od.Product_ID
GROUP BY p.Product_ID, p.Product_Name;



-- CTE AND RUNNING TOTAL ANALYSIS

WITH Monthly_Sales AS (
    SELECT
        DATE_FORMAT(o.Order_Date, '%Y-%m') AS Sales_Month,
        SUM(od.Quantity * od.Unit_Price) AS Monthly_Revenue
    FROM Orders o
    INNER JOIN Order_Details od
        ON o.Order_ID = od.Order_ID
    GROUP BY DATE_FORMAT(o.Order_Date, '%Y-%m')
)
SELECT
    Sales_Month,
    Monthly_Revenue,
    SUM(Monthly_Revenue) OVER (
        ORDER BY Sales_Month
    ) AS Running_Revenue
FROM Monthly_Sales;


-- STORE PERFORMANCE ANALYSIS

SELECT
    s.Store_Name,
    SUM(od.Quantity * od.Unit_Price) AS Store_Revenue,
    ROUND(
        SUM(od.Quantity * od.Unit_Price) * 100.0 /
        (SELECT SUM(Quantity * Unit_Price)
         FROM Order_Details),
        2
    ) AS Revenue_Percentage
FROM Stores s
INNER JOIN Orders o
    ON s.Store_ID = o.Store_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY s.Store_ID, s.Store_Name
ORDER BY Store_Revenue DESC;


-- TOP-SELLING PRODUCT BY CATEGORY

WITH Product_Sales AS (
    SELECT
        p.Category,
        p.Product_Name,
        SUM(od.Quantity) AS Total_Quantity_Sold,
        RANK() OVER (
            PARTITION BY p.Category
            ORDER BY SUM(od.Quantity) DESC
        ) AS Product_Rank
    FROM Products p
    INNER JOIN Order_Details od
        ON p.Product_ID = od.Product_ID
    GROUP BY p.Category, p.Product_ID, p.Product_Name
)
SELECT
    Category,
    Product_Name,
    Total_Quantity_Sold
FROM Product_Sales
WHERE Product_Rank = 1;


-- SALES BY STATE



SELECT
    c.State,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.State
ORDER BY Total_Revenue DESC;




-- SALES BY GENDER

SELECT
    c.Gender,
    SUM(od.Quantity * od.Unit_Price) AS Total_Revenue
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY c.Gender
ORDER BY Total_Revenue DESC;




-- AVERAGE ORDER VALUE BY STORE

SELECT
    s.Store_Name,
    COUNT(DISTINCT o.Order_ID) AS Total_Orders,
    SUM(od.Quantity * od.Unit_Price) /
    COUNT(DISTINCT o.Order_ID) AS Average_Order_Value
FROM Stores s
INNER JOIN Orders o
    ON s.Store_ID = o.Store_ID
INNER JOIN Order_Details od
    ON o.Order_ID = od.Order_ID
GROUP BY s.Store_ID, s.Store_Name
ORDER BY Average_Order_Value DESC;



-- REVENUE CONTRIBUTION BY CATEGORY

SELECT
    p.Category,
    SUM(od.Quantity * od.Unit_Price) AS Category_Revenue,
    ROUND(
        SUM(od.Quantity * od.Unit_Price) * 100 /
        (SELECT SUM(Quantity * Unit_Price)
         FROM Order_Details),
        2
    ) AS Revenue_Percentage
FROM Products p
INNER JOIN Order_Details od
    ON p.Product_ID = od.Product_ID
GROUP BY p.Category
ORDER BY Revenue_Percentage DESC;


-- PROJECT VALIDATION: TABLE ROW COUNTS


SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Rows FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Details', COUNT(*) FROM Order_Details
UNION ALL
SELECT 'Stores', COUNT(*) FROM Stores;


-- PROJECT VALIDATION: TOTAL REVENUE


SELECT
    SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Order_Details;


-- PROJECT VALIDATION: CHECK DUPLICATE IDs

SELECT Customer_ID, COUNT(*)
FROM Customers
GROUP BY Customer_ID
HAVING COUNT(*) > 1;


-- PROJECT VALIDATION: CHECK INVALID CUSTOMER REFERENCES


SELECT o.Order_ID, o.Customer_ID
FROM Orders o
LEFT JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;


-- PROJECT VALIDATION: CHECK INVALID PRODUCT REFERENCES


SELECT
    od.Order_Detail_ID,
    od.Product_ID
FROM Order_Details od
LEFT JOIN Products p
    ON od.Product_ID = p.Product_ID
WHERE p.Product_ID IS NULL;



-- PROJECT VALIDATION: CHECK INVALID STORE REFERENCES


SELECT
    o.Order_ID,
    o.Store_ID
FROM Orders o
LEFT JOIN Stores s
    ON o.Store_ID = s.Store_ID
WHERE s.Store_ID IS NULL;


-- PROJECT VALIDATION: CHECK NULL VALUES IN CUSTOMERS


SELECT *
FROM Customers
WHERE Customer_ID IS NULL
   OR Customer_Name IS NULL
   OR Gender IS NULL
   OR City IS NULL
   OR State IS NULL
   OR Registration_Date IS NULL;

   -- PROJECT VALIDATION: CHECK NULL VALUES IN PRODUCTS

   SELECT *
FROM Products
WHERE Product_ID IS NULL
   OR Product_Name IS NULL
   OR Category IS NULL
   OR Price IS NULL
   OR Stock_Quantity IS NULL;


   -- PROJECT VALIDATION: CHECK NULL VALUES IN ORDERS

SELECT *
FROM Orders
WHERE Order_ID IS NULL
   OR Customer_ID IS NULL
   OR Order_Date IS NULL
   OR Store_ID IS NULL;

   -- PROJECT VALIDATION: CHECK NULL VALUES IN ORDER_DETAILS

SELECT *
FROM Order_Details
WHERE Order_Detail_ID IS NULL
   OR Order_ID IS NULL
   OR Product_ID IS NULL
   OR Quantity IS NULL
   OR Unit_Price IS NULL;
