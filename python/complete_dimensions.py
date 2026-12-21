
import pandas as pd
import mysql.connector

# Read sales dataset
sales = pd.read_csv("data/cleaned/sales_cleaned.csv")

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

# Get existing customer IDs
cursor.execute("SELECT customer_id FROM Dim_Customer")
existing_customers = {row[0] for row in cursor.fetchall()}

missing_customers = set(sales["customer_id"].dropna()) - existing_customers

for customer_id in sorted(missing_customers):
    cursor.execute("""
        INSERT INTO Dim_Customer
        (customer_id, customer_name, email, city, state, registration_date)
        VALUES (%s, %s, NULL, NULL, NULL, NULL)
    """, (customer_id, "Unknown Customer"))

# Get existing product IDs
cursor.execute("SELECT product_id FROM Dim_Product")
existing_products = {row[0] for row in cursor.fetchall()}

missing_products = set(sales["product_id"].dropna()) - existing_products

for product_id in sorted(missing_products):
    cursor.execute("""
        INSERT INTO Dim_Product
        (product_id, product_name, category, unit_price, supplier_name)
        VALUES (%s, %s, NULL, NULL, NULL)
    """, (product_id, "Unknown Product"))

# Get existing store IDs
cursor.execute("SELECT store_id FROM Dim_Store")
existing_stores = {row[0] for row in cursor.fetchall()}

missing_stores = set(sales["store_id"].dropna()) - existing_stores

for store_id in sorted(missing_stores):
    cursor.execute("""
        INSERT INTO Dim_Store
        (store_id, store_name, city, state, store_manager)
        VALUES (%s, %s, NULL, NULL, NULL)
    """, (store_id, "Unknown Store"))

connection.commit()

print("Missing dimension records added successfully!")
print("Customers added:", len(missing_customers))
print("Products added:", len(missing_products))
print("Stores added:", len(missing_stores))

cursor.close()
connection.close()
