
import pandas as pd

# Load the four retail datasets
customers = pd.read_csv("data/raw/customers.csv")
products = pd.read_csv("data/raw/products.csv")
stores = pd.read_csv("data/raw/stores.csv")
sales = pd.read_csv("data/raw/sales.csv")

# Display first five rows
print("CUSTOMER DATA")
print(customers.head())

print("\nPRODUCT DATA")
print(products.head())

print("\nSTORE DATA")
print(stores.head())

print("\nSALES DATA")
print(sales.head())

print("\n========== DATASET SHAPES ==========")

print("Customers:", customers.shape)
print("Products:", products.shape)
print("Stores:", stores.shape)
print("Sales:", sales.shape)


# Question 19: Identify missing values

print("\n========== MISSING VALUES ==========")

print("\nCustomer Missing Values:")
print(customers.isnull().sum())

print("\nProduct Missing Values:")
print(products.isnull().sum())

print("\nStore Missing Values:")
print(stores.isnull().sum())

print("\nSales Missing Values:")
print(sales.isnull().sum())


# Question 20: Identify duplicate records

print("\n========== DUPLICATE RECORDS ==========")

print("\nCustomer Duplicates:")
print(customers.duplicated().sum())

print("\nProduct Duplicates:")
print(products.duplicated().sum())

print("\nStore Duplicates:")
print(stores.duplicated().sum())

print("\nSales Duplicates:")
print(sales.duplicated().sum())


# Question 21: Analyse data types

print("\n========== DATA TYPES ==========")

print("\nCustomer Data Types:")
print(customers.dtypes)

print("\nProduct Data Types:")
print(products.dtypes)

print("\nStore Data Types:")
print(stores.dtypes)

print("\nSales Data Types:")
print(sales.dtypes)


# Question 22: Identify invalid values

print("\n========== INVALID VALUES ==========")

print("\nInvalid Quantity:")
print(sales[sales["quantity"] <= 0])

print("\nInvalid Unit Price:")
print(sales[sales["unit_price"] <= 0])

print("\nInvalid Discount:")
print(sales[sales["discount"] < 0])

print("\nDiscount Greater Than Sales Amount:")
print(sales[sales["discount"] >
          sales["quantity"] * sales["unit_price"]])


# Question 23: Generate Basic Data Profiling Report

datasets = {
    "Customers": customers,
    "Products": products,
    "Stores": stores,
    "Sales": sales
}

report = open("reports/data_profiling_report.txt", "w")

for name, df in datasets.items():

    report.write("\n========== " + name + " ==========\n")

    report.write("\nNumber of Records and Columns:\n")
    report.write(str(df.shape) + "\n")

    report.write("\nMissing Values:\n")
    report.write(str(df.isnull().sum()) + "\n")

    report.write("\nDuplicate Records:\n")
    report.write(str(df.duplicated().sum()) + "\n")

    report.write("\nData Types:\n")
    report.write(str(df.dtypes) + "\n")

    report.write("\nStatistical Summary:\n")
    report.write(str(df.describe(include="all")) + "\n")

report.close()

print("\nData profiling report generated successfully!")
print("Location: reports/data_profiling_report.txt")


# Question 24: Identify duplicate customer records

print("\n========== QUESTION 24: DUPLICATE CUSTOMERS ==========")

# Check completely duplicated rows
print("\nCompletely Duplicate Customer Records:")
print(customers[customers.duplicated()])

# Check duplicate customer IDs
print("\nDuplicate Customer IDs:")
print(customers[
    customers.duplicated(subset=["customer_id"], keep=False)
].sort_values("customer_id"))

# Count duplicate customer IDs
print("\nNumber of Duplicate Customer IDs:")
print(customers.duplicated(subset=["customer_id"]).sum())


# Question 25: Identify missing customer and product information

print("\n========== QUESTION 25: MISSING INFORMATION ==========")

# Create copies for checking missing and blank values
customer_check = customers.replace(r"^\s*$", pd.NA, regex=True)
product_check = products.replace(r"^\s*$", pd.NA, regex=True)

print("\nCustomer Missing Values:")
print(customer_check.isnull().sum())

print("\nCustomer Records With Missing Information:")
print(customer_check[customer_check.isnull().any(axis=1)])

print("\nProduct Missing Values:")
print(product_check.isnull().sum())

print("\nProduct Records With Missing Information:")
print(product_check[product_check.isnull().any(axis=1)])


# Question 26: Validate customer email addresses

print("\n========== QUESTION 26: EMAIL VALIDATION ==========")

email_pattern = r"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"

# Check email format
invalid_emails = customers[
    ~customers["Email"].astype("string").str.strip().str.match(
        email_pattern, na=False
    )
]

print("\nInvalid Email Records:")
print(invalid_emails[["customer_id", "customer_name", "Email"]])

print("\nNumber of Invalid Emails:")
print(len(invalid_emails))

print("\nNumber of Valid Emails:")
print(len(customers) - len(invalid_emails))


# Question 27: Inspect city and state names

print("\n========== QUESTION 27: CITY AND STATE STANDARDISATION ==========")

print("\nCustomer Cities:")
print(customers["City"].unique())

print("\nCustomer States:")
print(customers["State"].unique())

print("\nStore Cities:")
print(stores["city"].unique())

print("\nStore States:")
print(stores["state"].unique())


# Question 27: Standardise city and state names

print("\n========== QUESTION 27: STANDARDISATION ==========")

# Create working copies to protect original datasets
customers_clean = customers.copy()
products_clean = products.copy()
stores_clean = stores.copy()
sales_clean = sales.copy()

# Standardise customer city and state
customers_clean["City"] = customers_clean["City"].str.strip().str.title()
customers_clean["State"] = customers_clean["State"].str.strip().str.title()

# Standardise store city and state
stores_clean["city"] = stores_clean["city"].str.strip().str.title()
stores_clean["state"] = stores_clean["state"].str.strip().str.title()

# Correct Bangalore to Bengaluru
stores_clean["city"] = stores_clean["city"].replace({
    "Bangalore": "Bengaluru"
})

print("\nStandardised Customer Cities:")
print(customers_clean["City"].unique())

print("\nStandardised Customer States:")
print(customers_clean["State"].unique())

print("\nStandardised Store Cities:")
print(stores_clean["city"].unique())

print("\nStandardised Store States:")
print(stores_clean["state"].unique())


# Question 28: Identify invalid transactions

print("\n========== QUESTION 28: INVALID TRANSACTIONS ==========")

# Identify invalid quantities
invalid_quantity = sales_clean[
    sales_clean["quantity"].isna() |
    (sales_clean["quantity"] <= 0)
]

# Identify invalid unit prices
invalid_price = sales_clean[
    sales_clean["unit_price"].isna() |
    (sales_clean["unit_price"] <= 0)
]

print("\nTransactions With Invalid Quantity:")
print(invalid_quantity[["transaction_id", "quantity"]])

print("\nNumber of Invalid Quantity Transactions:")
print(len(invalid_quantity))

print("\nTransactions With Invalid Unit Price:")
print(invalid_price[["transaction_id", "unit_price"]])

print("\nNumber of Invalid Price Transactions:")
print(len(invalid_price))


# Question 29: Handle missing transaction values

print("\n========== QUESTION 29: MISSING TRANSACTION VALUES ==========")

# Identify missing transaction values
missing_transactions = sales_clean[
    sales_clean.isnull().any(axis=1)
]

print("\nTransactions With Missing Values:")
print(missing_transactions)

print("\nMissing Values Count:")
print(sales_clean.isnull().sum())

# Create a dataset without records containing missing values
sales_no_missing = sales_clean.dropna().copy()

print("\nTransactions Before Handling:")
print(len(sales_clean))

print("\nTransactions After Handling:")
print(len(sales_no_missing))

print("\nTransactions Removed Due To Missing Values:")
print(len(sales_clean) - len(sales_no_missing))



# Question 30: Calculate net sales for valid transactions

print("\n========== QUESTION 30: NET SALES CALCULATION ==========")

# Start with transactions without missing values
valid_sales = sales_no_missing.copy()

# Keep only valid quantities, prices and discounts
valid_sales = valid_sales[
    (valid_sales["quantity"] > 0) &
    (valid_sales["unit_price"] > 0) &
    (valid_sales["discount"] >= 0)
].copy()

# Calculate gross sales
valid_sales["gross_sales"] = (
    valid_sales["quantity"] * valid_sales["unit_price"]
)

# Remove discounts greater than gross sales
valid_sales = valid_sales[
    valid_sales["discount"] <= valid_sales["gross_sales"]
].copy()

# Calculate net sales
valid_sales["net_sales"] = (
    valid_sales["gross_sales"] - valid_sales["discount"]
)

print("\nValid Transactions:")
print(len(valid_sales))

print("\nFirst Five Net Sales Records:")
print(valid_sales[
    ["transaction_id", "quantity", "unit_price",
     "discount", "gross_sales", "net_sales"]
].head())

print("\nTotal Net Sales:")
print(round(valid_sales["net_sales"].sum(), 2))



# Save cleaned datasets separately

from pathlib import Path

print("\n========== SAVING CLEANED DATASETS ==========")

# Create cleaned folder if it does not exist
cleaned_folder = Path("data/cleaned")
cleaned_folder.mkdir(parents=True, exist_ok=True)

# Save each cleaned dataset
customers_clean.to_csv(cleaned_folder / "customers_cleaned.csv", index=False)
products_clean.to_csv(cleaned_folder / "products_cleaned.csv", index=False)
stores_clean.to_csv(cleaned_folder / "stores_cleaned.csv", index=False)
valid_sales.to_csv(cleaned_folder / "sales_cleaned.csv", index=False)

print("\nCleaned datasets saved successfully!")

print("\nFiles saved:")
print("customers_cleaned.csv")
print("products_cleaned.csv")
print("stores_cleaned.csv")
print("sales_cleaned.csv")

