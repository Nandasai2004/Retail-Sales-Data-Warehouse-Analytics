CREATE DATABASE Retail_Sales_DWH;

USE Retail_Sales_DWH;


CREATE TABLE Dim_Customer (
    Customer_Key INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID VARCHAR(20) NOT NULL,
    Customer_Name VARCHAR(100),
    Email VARCHAR(150),
    City VARCHAR(50),
    State VARCHAR(50),
    Registration_Date DATE,
    UNIQUE (Customer_ID)
);

CREATE TABLE Dim_Product (
    Product_Key INT AUTO_INCREMENT PRIMARY KEY,
    Product_ID VARCHAR(20) NOT NULL,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Unit_Price DECIMAL(12,2),
    Supplier_Name VARCHAR(100),
    UNIQUE (Product_ID)
);

CREATE TABLE Dim_Store (
    Store_Key INT AUTO_INCREMENT PRIMARY KEY,
    Store_ID VARCHAR(20) NOT NULL,
    Store_Name VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    Store_Manager VARCHAR(100),
    UNIQUE (Store_ID)
);


CREATE TABLE Dim_Date (
    Date_Key INT PRIMARY KEY,
    Full_Date DATE NOT NULL,
    Day INT,
    Month INT,
    Month_Name VARCHAR(20),
    Quarter INT,
    Year INT,
    Week_Number INT,
    UNIQUE (Full_Date)
);


CREATE TABLE Fact_Sales (
    Sales_Key BIGINT AUTO_INCREMENT PRIMARY KEY,

    Transaction_ID VARCHAR(30) NOT NULL,
    Line_Number INT NOT NULL,

    Customer_Key INT NOT NULL,
    Product_Key INT NOT NULL,
    Store_Key INT NOT NULL,
    Date_Key INT NOT NULL,

    Quantity INT NOT NULL,
    Unit_Price DECIMAL(12,2) NOT NULL,
    Discount_Amount DECIMAL(12,2),
    Gross_Sales DECIMAL(14,2),
    Net_Sales DECIMAL(14,2),
    Payment_Mode VARCHAR(30),

    UNIQUE (Transaction_ID, Line_Number),

    FOREIGN KEY (Customer_Key)
        REFERENCES Dim_Customer(Customer_Key),

    FOREIGN KEY (Product_Key)
        REFERENCES Dim_Product(Product_Key),

    FOREIGN KEY (Store_Key)
        REFERENCES Dim_Store(Store_Key),

    FOREIGN KEY (Date_Key)
        REFERENCES Dim_Date(Date_Key)
);



USE Retail_Sales_DWH;

SHOW TABLES;


SELECT COUNT(*) FROM Dim_Customer;

SELECT COUNT(*) FROM Dim_Product;

SELECT COUNT(*) FROM Dim_Store;

SELECT COUNT(*) FROM Dim_Date;

SELECT COUNT(*) FROM Fact_Sales;

CREATE TABLE IF NOT EXISTS Fact_Sales (
    Sales_Key BIGINT AUTO_INCREMENT PRIMARY KEY,
    Transaction_ID VARCHAR(30) NOT NULL,
    Line_Number INT NOT NULL,
    Customer_Key INT NOT NULL,
    Product_Key INT NOT NULL,
    Store_Key INT NOT NULL,
    Date_Key INT NOT NULL,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(12,2) NOT NULL,
    Discount_Amount DECIMAL(12,2),
    Gross_Sales DECIMAL(14,2),
    Net_Sales DECIMAL(14,2),
    Payment_Mode VARCHAR(30),

    UNIQUE (Transaction_ID, Line_Number),

    FOREIGN KEY (Customer_Key)
        REFERENCES Dim_Customer(Customer_Key),

    FOREIGN KEY (Product_Key)
        REFERENCES Dim_Product(Product_Key),

    FOREIGN KEY (Store_Key)
        REFERENCES Dim_Store(Store_Key),

    FOREIGN KEY (Date_Key)
        REFERENCES Dim_Date(Date_Key)
);

# Define primary and foreign key relationships
ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_customer
FOREIGN KEY (Customer_Key)
REFERENCES Dim_Customer(Customer_Key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (Product_Key)
REFERENCES Dim_Product(Product_Key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_store
FOREIGN KEY (Store_Key)
REFERENCES Dim_Store(Store_Key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_date
FOREIGN KEY (Date_Key)
REFERENCES Dim_Date(Date_Key);

USE Retail_Sales_DWH;

SELECT 'Dim_Customer' AS Table_Name, COUNT(*) AS Total_Records
FROM Dim_Customer

UNION ALL

SELECT 'Dim_Product', COUNT(*) FROM Dim_Product

UNION ALL

SELECT 'Dim_Store', COUNT(*) FROM Dim_Store

UNION ALL

SELECT 'Dim_Date', COUNT(*) FROM Dim_Date

UNION ALL

SELECT 'Fact_Sales', COUNT(*) FROM Fact_Sales;


SELECT * FROM Dim_Customer LIMIT 5;

SELECT * FROM Dim_Product LIMIT 5;

SELECT * FROM Dim_Store LIMIT 5;

SELECT * FROM Dim_Date LIMIT 5;

SELECT * FROM Fact_Sales LIMIT 10;

SELECT COUNT(*) AS Invalid_Records
FROM Fact_Sales f
LEFT JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
LEFT JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
LEFT JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
LEFT JOIN Dim_Date d
    ON f.Date_Key = d.Date_Key
WHERE c.Customer_Key IS NULL
   OR p.Product_Key IS NULL
   OR s.Store_Key IS NULL
   OR d.Date_Key IS NULL;


SELECT
    COUNT(*) AS Total_Transactions,
    SUM(Quantity) AS Total_Quantity,
    SUM(Gross_Sales) AS Total_Gross_Sales,
    SUM(Discount_Amount) AS Total_Discount,
    SUM(Net_Sales) AS Total_Net_Sales
FROM Fact_Sales;


SELECT
    f.Transaction_ID,
    c.Customer_Name,
    p.Product_Name,
    s.Store_Name,
    d.Full_Date,
    f.Quantity,
    f.Gross_Sales,
    f.Discount_Amount,
    f.Net_Sales
FROM Fact_Sales f
JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
JOIN Dim_Date d
    ON f.Date_Key = d.Date_Key
LIMIT 10;



# Task-5  SQL Business Analysis

USE Retail_Sales_DWH;

# Calculate the total sales revenue generated by the company.
SELECT
    ROUND(SUM(Net_Sales), 2) AS Total_Sales_Revenue
FROM Fact_Sales;


# 49. Find the total number of sales transactions.
SELECT
    COUNT(DISTINCT Transaction_ID) AS Total_Transactions
FROM Fact_Sales;

# 50. Identify the top 10 best-selling products based on quantity sold.
SELECT
    p.Product_ID,
    p.Product_Name,
    SUM(f.Quantity) AS Total_Quantity_Sold
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

# 51. Identify the top five customers based on total purchase value.


SELECT
    c.Customer_ID,
    c.Customer_Name,
    ROUND(SUM(f.Net_Sales), 2) AS Total_Purchase_Value
FROM Fact_Sales f
JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Purchase_Value DESC
LIMIT 5;

# 52. Calculate monthly sales revenue.
SELECT
    d.Year,
    d.Month,
    d.Month_Name,
    ROUND(SUM(f.Net_Sales), 2) AS Monthly_Revenue
FROM Fact_Sales f
JOIN Dim_Date d
    ON f.Date_Key = d.Date_Key
GROUP BY d.Year, d.Month, d.Month_Name
ORDER BY d.Year, d.Month;

# 53. Identify the store that generated the highest sales revenue.
SELECT
    s.Store_ID,
    s.Store_Name,
    ROUND(SUM(f.Net_Sales), 2) AS Total_Revenue
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
GROUP BY s.Store_ID, s.Store_Name
ORDER BY Total_Revenue DESC
LIMIT 1;


# 54. Calculate category-wise sales revenue.
SELECT
    p.Category,
    ROUND(SUM(f.Net_Sales), 2) AS Category_Revenue
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
GROUP BY p.Category
ORDER BY Category_Revenue DESC;

# 55. Calculate the average transaction value.
SELECT
    ROUND(AVG(Transaction_Total), 2) AS Average_Transaction_Value
FROM (
    SELECT
        Transaction_ID,
        SUM(Net_Sales) AS Transaction_Total
    FROM Fact_Sales
    GROUP BY Transaction_ID
) AS Transaction_Summary;

# 56. Identify customers who have not made any purchases.

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Email,
    c.City
FROM Dim_Customer c
LEFT JOIN Fact_Sales f
    ON c.Customer_Key = f.Customer_Key
WHERE f.Customer_Key IS NULL;

# 57. Identify products that have never been sold.
SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Unit_Price
FROM Dim_Product p
LEFT JOIN Fact_Sales f
    ON p.Product_Key = f.Product_Key
WHERE f.Product_Key IS NULL;

# 58. Calculate the total discount provided by each store.
SELECT
    s.Store_ID,
    s.Store_Name,
    ROUND(SUM(f.Discount_Amount), 2) AS Total_Discount
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
GROUP BY s.Store_ID, s.Store_Name
ORDER BY Total_Discount DESC;


#59. Identify the highest-revenue month.
SELECT
    d.Year,
    d.Month,
    d.Month_Name,
    ROUND(SUM(f.Net_Sales), 2) AS Monthly_Revenue
FROM Fact_Sales f
JOIN Dim_Date d
    ON f.Date_Key = d.Date_Key
GROUP BY d.Year, d.Month, d.Month_Name
ORDER BY Monthly_Revenue DESC
LIMIT 1;

#60. Calculate the percentage contribution of each product category to total revenue.
SELECT
    p.Category,
    ROUND(SUM(f.Net_Sales), 2) AS Category_Revenue,
    ROUND(
        SUM(f.Net_Sales) * 100.0 /
        (SELECT SUM(Net_Sales) FROM Fact_Sales),
        2
    ) AS Revenue_Percentage
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
GROUP BY p.Category
ORDER BY Revenue_Percentage DESC;

# 61. Rank stores based on their total sales revenue using SQL window functions.

SELECT
    Store_ID,
    Store_Name,
    Total_Revenue,
    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Store_Rank
FROM (
    SELECT
        s.Store_ID,
        s.Store_Name,
        SUM(f.Net_Sales) AS Total_Revenue
    FROM Fact_Sales f
    JOIN Dim_Store s
        ON f.Store_Key = s.Store_Key
    GROUP BY s.Store_ID, s.Store_Name
) AS Store_Summary;

# 62. Identify customers whose total purchase value is greater than the average customer purchase value.
SELECT
    c.Customer_ID,
    c.Customer_Name,
    ROUND(SUM(f.Net_Sales), 2) AS Total_Purchase_Value
FROM Fact_Sales f
JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
GROUP BY c.Customer_ID, c.Customer_Name
HAVING SUM(f.Net_Sales) > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT
            Customer_Key,
            SUM(Net_Sales) AS Customer_Total
        FROM Fact_Sales
        GROUP BY Customer_Key
    ) AS Customer_Summary
)
ORDER BY Total_Purchase_Value DESC;


USE Retail_Sales_DWH;

# TASK - 6 
# Check for duplicate transaction IDs or duplicate transaction lines
SELECT
    Transaction_ID,
    COUNT(*) AS Line_Count
FROM Fact_Sales
GROUP BY Transaction_ID
HAVING COUNT(*) > 1;

# B. Find duplicate transaction lines
SELECT
    Transaction_ID,
    Line_Number,
    COUNT(*) AS Duplicate_Count
FROM Fact_Sales
GROUP BY Transaction_ID, Line_Number
HAVING COUNT(*) > 1;



# 64. Verify customer IDs against the customer dimension
SELECT
    f.Transaction_ID,
    f.Customer_Key
FROM Fact_Sales f
LEFT JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
WHERE c.Customer_Key IS NULL;

# 65. Verify product IDs against the product dimension

SELECT
    f.Transaction_ID,
    f.Product_Key
FROM Fact_Sales f
LEFT JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
WHERE p.Product_Key IS NULL;

# 66. Verify store IDs against the store dimension

SELECT
    f.Transaction_ID,
    f.Store_Key
FROM Fact_Sales f
LEFT JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
WHERE s.Store_Key IS NULL;

# 67. Compare source transaction count with loaded fact table count
SELECT
    COUNT(*) AS Loaded_Fact_Rows,
    COUNT(DISTINCT Transaction_ID) AS Loaded_Transactions
FROM Fact_Sales;

# 68. Verify the accuracy of sales amount calculations

SELECT
    Transaction_ID,
    Line_Number,
    Quantity,
    Unit_Price,
    Discount_Amount,
    Gross_Sales,
    Net_Sales
FROM Fact_Sales
WHERE
    ABS(Gross_Sales - (Quantity * Unit_Price)) > 0.01
    OR
    ABS(Net_Sales -
        (Gross_Sales - COALESCE(Discount_Amount, 0))) > 0.01;

SELECT
    COUNT(*) AS Total_Records,
    SUM(
        CASE
            WHEN ABS(Gross_Sales - Quantity * Unit_Price) <= 0.01
             AND ABS(Net_Sales -
                 (Gross_Sales - COALESCE(Discount_Amount, 0))) <= 0.01
            THEN 1 ELSE 0
        END
    ) AS Correct_Records
FROM Fact_Sales;

# 69. Identify records rejected during the data-loading process

CREATE TABLE IF NOT EXISTS Rejected_Sales_Audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    Transaction_ID VARCHAR(30),
    Rejection_Reason VARCHAR(255),
    Rejected_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

# 70. Prepare a data-quality validation report
SELECT
    'Duplicate Transaction Lines' AS Validation_Check,
    COUNT(*) AS Issue_Count
FROM (
    SELECT Transaction_ID, Line_Number
    FROM Fact_Sales
    GROUP BY Transaction_ID, Line_Number
    HAVING COUNT(*) > 1
) AS duplicates

UNION ALL

SELECT
    'Invalid Customer References',
    COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Customer c
    ON f.Customer_Key = c.Customer_Key
WHERE c.Customer_Key IS NULL

UNION ALL

SELECT
    'Invalid Product References',
    COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Product p
    ON f.Product_Key = p.Product_Key
WHERE p.Product_Key IS NULL

UNION ALL

SELECT
    'Invalid Store References',
    COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Store s
    ON f.Store_Key = s.Store_Key
WHERE s.Store_Key IS NULL

UNION ALL

SELECT
    'Invalid Date References',
    COUNT(*)
FROM Fact_Sales f
LEFT JOIN Dim_Date d
    ON f.Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL

UNION ALL

SELECT
    'Incorrect Sales Calculations',
    COUNT(*)
FROM Fact_Sales
WHERE
    ABS(Gross_Sales - Quantity * Unit_Price) > 0.01
    OR ABS(Net_Sales -
        (Gross_Sales - COALESCE(Discount_Amount, 0))) > 0.01

UNION ALL

SELECT
    'Invalid Quantity or Discount',
    COUNT(*)
FROM Fact_Sales
WHERE Quantity <= 0
   OR Discount_Amount < 0;


# TASK 7: Business Reporting and Visualisation
#71. Develop a basic sales analytics dashboard using Power BI or Excel.
USE Retail_Sales_DWH;

# 71. Total Sales Revenue
SELECT
    SUM(Net_Sales) AS Total_Revenue
FROM Fact_Sales;

#72. Total Transactions
SELECT
    COUNT(DISTINCT Transaction_ID) AS Total_Transactions
FROM Fact_Sales;

# 73. Monthly Sales Trends
SELECT
    d.Year,
    d.Month,
    SUM(f.Net_Sales) AS Monthly_Sales
FROM Fact_Sales f
JOIN Dim_Date d
    ON f.Date_ID = d.Date_ID
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;

DESCRIBE Fact_Sales;

DESCRIBE Dim_Date;


# 74. Top 10 Selling Products
SELECT
    p.Product_Name,
    SUM(f.Quantity) AS Total_Quantity,
    SUM(f.Net_Sales) AS Total_Revenue
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Total_Quantity DESC
LIMIT 10;

DESCRIBE Fact_Sales;

DESCRIBE Dim_Product;

SELECT
    p.Product_Name,
    SUM(f.Quantity) AS Total_Quantity_Sold,
    SUM(f.Net_Sales) AS Total_Revenue
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.Product_ID = p.Product_ID
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

USE Retail_Sales_DWH;

SHOW TABLES;

SHOW COLUMNS FROM Fact_Sales;

SHOW COLUMNS FROM Dim_Product;



USE Retail_Sales_DWH;

SHOW COLUMNS FROM Fact_Sales;

SHOW COLUMNS FROM Dim_Product;

SELECT * FROM Fact_Sales LIMIT 5;


# 74. Store-wise Sales Performance and Category-wise Sales Distribution
DESCRIBE Fact_Sales;
DESCRIBE Dim_Store;

SELECT
    s.Store_Name,
    SUM(f.Net_Sales) AS Total_Sales
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.Store_ID = s.Store_ID
GROUP BY s.Store_ID, s.Store_Name
ORDER BY Total_Sales DESC;


USE Retail_Sales_DWH;

SELECT * FROM Fact_Sales;
SELECT * FROM Dim_Customer;
SELECT * FROM Dim_Product;
SELECT * FROM Dim_Store;
SELECT * FROM Dim_Date;

USE Retail_Sales_DWH;

SELECT * FROM Fact_Sales;

SELECT * FROM Dim_Customer;

SELECT * FROM Dim_Product;

SELECT * FROM Dim_Store;

SELECT * FROM Dim_Date;


USE Retail_Sales_DWH;

SELECT * FROM Fact_Sales;
SELECT * FROM Dim_Product;



USE Retail_Sales_DWH;

SELECT * FROM Fact_Sales;

SELECT *
FROM Retail_Sales_DWH.Fact_Sales
INTO OUTFILE '/tmp/Fact_Sales.csv'
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n';



















