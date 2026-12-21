
import pandas as pd
import mysql.connector

# Read cleaned sales data
sales = pd.read_csv("data/cleaned/sales_cleaned.csv")

# Convert transaction dates
sales["transaction_date"] = pd.to_datetime(
    sales["transaction_date"],
    format="mixed",
    errors="coerce",
    dayfirst=True
)

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

# Prevent accidental duplicate loading
cursor.execute("SELECT COUNT(*) FROM Fact_Sales")
existing_count = cursor.fetchone()[0]

if existing_count > 0:
    raise Exception("Fact_Sales already contains records. Loading stopped.")

# Get dimension key mappings
cursor.execute("SELECT customer_id, customer_key FROM Dim_Customer")
customer_map = dict(cursor.fetchall())

cursor.execute("SELECT product_id, product_key FROM Dim_Product")
product_map = dict(cursor.fetchall())

cursor.execute("SELECT store_id, store_key FROM Dim_Store")
store_map = dict(cursor.fetchall())

cursor.execute("SELECT full_date, date_key FROM Dim_Date")
date_map = {pd.Timestamp(d): key for d, key in cursor.fetchall()}

# Prepare fact records
records = []
invalid_dates = 0
unmatched_records = 0

for _, row in sales.iterrows():

    date = row["transaction_date"]

    if pd.isna(date):
        invalid_dates += 1
        continue

    customer_key = customer_map.get(row["customer_id"])
    product_key = product_map.get(row["product_id"])
    store_key = store_map.get(row["store_id"])
    date_key = date_map.get(date.normalize())

    if None in (customer_key, product_key, store_key, date_key):
        unmatched_records += 1
        continue

    records.append((
        row["transaction_id"],
        customer_key,
        product_key,
        store_key,
        date_key,
        row["quantity"],
        row["unit_price"],
        row["discount"],
        row["gross_sales"],
        row["net_sales"],
        row["payment_mode"]
    ))

# Insert records
if records:
    insert_query = """
    INSERT INTO Fact_Sales
    (transaction_id, customer_key, product_key, store_key,
     date_key, quantity, unit_price, discount,
     gross_sales, net_sales, payment_mode)
    VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """

    cursor.executemany(insert_query, records)
    connection.commit()

print("Sales loading completed!")
print("Sales records inserted:", len(records))
print("Invalid dates skipped:", invalid_dates)
print("Unmatched records skipped:", unmatched_records)

cursor.close()
connection.close()
