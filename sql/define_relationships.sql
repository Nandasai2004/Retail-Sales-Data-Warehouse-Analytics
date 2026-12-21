
-- QUESTION 35: DEFINE FOREIGN KEY RELATIONSHIPS

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_customer
FOREIGN KEY (customer_key)
REFERENCES Dim_Customer(customer_key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (product_key)
REFERENCES Dim_Product(product_key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_store
FOREIGN KEY (store_key)
REFERENCES Dim_Store(store_key);

ALTER TABLE Fact_Sales
ADD CONSTRAINT fk_sales_date
FOREIGN KEY (date_key)
REFERENCES Dim_Date(date_key);
