# Retail Sales Data Warehouse & Analytics

**HCLTech Hackathon | Data Engineering Project**

## 1. Team Details

| Student | Name | Department |
|---|---|---|
| Student 1 | Kannaiahgari Tharun | CSE-IOT |
| Student 2 | Gorlamandala Nanda Sai | CSE-AIML |
| Student 3 | MAREDDY SAINATH REDDY | CSE-AIML |

## 2. Project Overview

The Retail Sales Data Warehouse & Analytics project focuses on collecting, cleaning, transforming, storing and analysing retail sales data.

The main objective is to convert raw retail datasets into structured and reliable information using SQL and data engineering techniques. Tableau Public is used to create visual dashboards and generate meaningful business insights.

## 3. Project Objectives

- Collect and explore raw retail sales datasets.
- Identify and handle duplicate and missing records.
- Clean and transform customer, product, store and sales data.
- Design a Retail Sales Data Warehouse.
- Create fact and dimension tables.
- Load valid records into the database.
- Perform data quality checks and validation.
- Develop interactive sales dashboards.
- Generate business insights to support decision-making.

## 4. System Architecture

![Retail Sales Data Warehouse Architecture](Architecture/Retail%20Sales%20Data%20Warehouse%20Architecture.png)

### Workflow

1. **Source Data:** Collect raw CSV files.
2. **Data Ingestion:** Import data for processing.
3. **Data Cleaning:** Handle duplicates, missing values and invalid records.
4. **Transformation:** Standardise data and calculate net sales.
5. **Data Warehouse:** Store validated data in MySQL.
6. **Data Validation:** Verify records, relationships and calculations.
7. **Analytics:** Use SQL queries and Tableau Public to generate reports.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| MySQL Workbench | Database creation and management |
| SQL | Data cleaning, transformation and querying |
| Python | Data exploration and processing |
| Jupyter Notebook | Data analysis |
| Tableau Public | Dashboard development |
| Git & GitHub | Version control and collaboration |

## 6. Dataset Description

The project uses four primary raw datasets:

- `sales.csv` – Retail sales transaction records.
- `customers.csv` – Customer information.
- `products.csv` – Product details.
- `stores.csv` – Store information.

### Cleaned Datasets

- `sales_cleaned.csv`
- `customers_cleaned.csv`
- `products_cleaned.csv`
- `stores_cleaned.csv`

### Rejected Records

- `invalid_transactions.csv`
- `invalid_discount_transactions.csv`

Invalid records are separated for investigation and are not included in the valid sales fact table.

## 7. Data Warehouse Design

The project follows a Star Schema design.

**Fact Table:**
- `Fact_Sales`

**Dimension Tables:**
- `Dim_Customer`
- `Dim_Product`
- `Dim_Store`
- `Dim_Date`

The fact table stores sales transaction information and connects to the dimension tables for analytical reporting.

## 8. Business Reporting & Visualisation

The Tableau dashboard covers:

1. Total Sales Revenue.
2. Total Transactions.
3. Monthly Sales Trends.
4. Store-wise Sales Performance.
5. Category-wise Sales Distribution.
6. Top Five Customers.
7. City-wise Sales Comparison.

## 9. Repository Structure

```text
Retail-Sales-Data-Warehouse-Analytics/
│
├── Architecture/
│   └── Retail Sales Data Warehouse Architecture.png
│
├── Raw_Data/
│   ├── README.txt
│   ├── sales.csv
│   ├── customers.csv
│   ├── products.csv
│   └── stores.csv
│
├── Cleaned_Data/
│   ├── sales_cleaned.csv
│   ├── customers_cleaned.csv
│   ├── products_cleaned.csv
│   ├── stores_cleaned.csv
│   ├── invalid_transactions.csv
│   └── invalid_discount_transactions.csv
│
├── Notebooks/
│   └── Retail_Sales_Data_Exploration.ipynb
│
├── SQL_Scripts/
│   └── retail.sql
│
└── README.md
```

## 10. Learning Outcomes

- Understanding data warehouse architecture.
- Practical experience with SQL and MySQL.
- Data cleaning and transformation techniques.
- ETL workflow implementation.
- Data quality and validation.
- Star Schema modelling.
- Business intelligence and data visualisation.
- Team collaboration using GitHub.

## 11. Conclusion

This hackathon project provided practical experience in building a Retail Sales Data Warehouse from raw data to business reporting. It helped us understand real-world data engineering workflows, database management, data validation, SQL analytics and dashboard development.

**The project demonstrates how raw retail data can be transformed into structured information and meaningful business insights.**

---

**Project:** Retail Sales Data Warehouse & Analytics  
**Domain:** Cloud Data Engineering / Data Engineering  
**Event:** HCLTech Hackathon
