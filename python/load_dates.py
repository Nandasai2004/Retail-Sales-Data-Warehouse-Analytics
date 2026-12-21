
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

# Remove invalid dates and get unique dates
dates = sales["transaction_date"].dropna().drop_duplicates()
dates = dates.sort_values()

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="Retail_Sales_DWH"
)

cursor = connection.cursor()

insert_query = """
INSERT INTO Dim_Date
(date_key, full_date, day, month, month_name, quarter, year)
VALUES (%s, %s, %s, %s, %s, %s, %s)
"""

records = []

for date in dates:
    records.append((
        int(date.strftime("%Y%m%d")),
        date.date(),
        date.day,
        date.month,
        date.strftime("%B"),
        date.quarter,
        date.year
    ))

cursor.executemany(insert_query, records)
connection.commit()

print("Date records loaded successfully!")
print("Total date records inserted:", cursor.rowcount)
print("Invalid dates excluded:", sales["transaction_date"].isna().sum())

cursor.close()
connection.close()
