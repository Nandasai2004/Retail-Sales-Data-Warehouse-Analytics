
import pandas as pd
import mysql.connector

# Read cleaned store data
stores = pd.read_csv("data/cleaned/stores_cleaned.csv")

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

# Insert store records
insert_query = """
INSERT INTO Dim_Store
(store_id, store_name, city, state, store_manager)
VALUES (%s, %s, %s, %s, %s)
"""

records = stores[
    ["store_id", "store_name", "city", "state", "store_manager"]
].values.tolist()

cursor.executemany(insert_query, records)

connection.commit()

print("Store records loaded successfully!")
print("Total records inserted:", cursor.rowcount)

cursor.close()
connection.close()
