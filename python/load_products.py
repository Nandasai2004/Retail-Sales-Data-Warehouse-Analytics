
import pandas as pd
import mysql.connector

# Read cleaned product data
products = pd.read_csv("data/cleaned/products_cleaned.csv")

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

# Insert product records
insert_query = """
INSERT INTO Dim_Product
(product_id, product_name, category, unit_price, supplier_name)
VALUES (%s, %s, %s, %s, %s)
"""

records = products[
    ["product_id", "product_name", "category", "unit_price", "supplier_name"]
].values.tolist()

cursor.executemany(insert_query, records)

connection.commit()

print("Product records loaded successfully!")
print("Total records inserted:", cursor.rowcount)

cursor.close()
connection.close()
