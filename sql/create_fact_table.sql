-- QUESTION 34: CREATE FACT TABLE

CREATE TABLE Fact_Sales (
    sales_key INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id VARCHAR(20),

    customer_key INT,
    product_key INT,
    store_key INT,
    date_key INT,

    quantity DECIMAL(10,2),
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),

    gross_sales DECIMAL(12,2),
    net_sales DECIMAL(12,2),

    payment_mode VARCHAR(50)
);