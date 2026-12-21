
import pandas as pd
import mysql.connector

# Read cleaned customer data
customers = pd.read_csv("data/cleaned/customers_cleaned.csv")

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

# Insert customer records
insert_query = """
INSERT INTO Dim_Customer
(customer_id, customer_name, email, city, state, registration_date)
VALUES (%s, %s, %s, %s, %s, %s)
"""

records = customers[
    ["customer_id", "customer_name", "Email", "City", "State", "registration_date"]
].values.tolist()

cursor.executemany(insert_query, records)

connection.commit()

print("Customer records loaded successfully!")
print("Total records inserted:", cursor.rowcount)

cursor.close()
connection.close()
