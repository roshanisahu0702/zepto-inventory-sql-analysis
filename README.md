# Zepto E-commerce Inventory Analysis using SQL
## Project Overview
This project focuses on analyzing Zepto e-commerce inventory data using PostgreSQL. The objective is to explore product-level data, perform data cleaning, analyze pricing and discount patterns, and generate meaningful business insights related to inventory management.

The project demonstrates an end-to-end SQL data analysis process, from importing raw data and cleaning it to answering business questions using SQL queries.

## Tools & Technologies
- PostgreSQL
- SQL
- pgAdmin

## Dataset Description
The dataset contains product-level inventory information from Zepto, including:
- Product ID (SKU)
- Product Name
- Category
- Maximum Retail Price (MRP)
- Discount Percentage
- Discounted Selling Price
- Available Quantity
- Product Weight
- Stock Availability

## Project Workflow

### 1. Database and Table Creation
- Created a PostgreSQL database.
- Designed a table with appropriate data types.
- Imported the raw CSV dataset into PostgreSQL.

### 2. Data Exploration
- Examined the dataset structure and records.
- Checked total records and product categories.
- Identified missing values and duplicate product listings.
- Analyzed stock availability.

### 3. Data Cleaning
- Created a separate cleaned table while preserving the raw data.
- Handled missing and invalid values.
- Converted product prices from paise into Indian rupees.
- Validated pricing information and discount calculations.

### 4. Business Analysis
Used SQL queries to answer business questions such as:

1. Find the top 10 best-value products based on discount percentage.
2. Identify products with high MRP that are out of stock.
3. Calculate estimated inventory revenue for each category.
4. Find products with MRP above ₹500 and discounts below 10%.
5. Identify the top 5 categories offering the highest average discount.
6. Calculate price per gram for products weighing 100g or more and identify the best value.
7. Group products into Low, Medium, and Bulk weight categories.
8. Calculate total inventory weight for each category.


## SQL Concepts Used
- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- CASE Statements
- Common Table Expressions (CTEs)
- Window Functions
- ROUND and NULLIF
- Data Cleaning and Validation
- Conditional Aggregation

## Key Business Insights
The analysis helps identify:
- Products with the highest discounts.
- Categories with higher estimated inventory value.
- Products with stock availability issues.
- Pricing differences between MRP and selling price.
- Product weight and price-per-gram patterns.

## Repository Structure
```text
zepto-ecommerce-inventory-analysis/
│
├── README.md
├── sql/
│   ├── 01_table_creation.sql
│   ├── 02_data_exploration.sql
│   ├── 03_data_cleaning.sql
│   └── 04_.sql
│
└── dataset/
    └── zepto_v2.csv
```

## How to Run the Project
1. Install PostgreSQL and pgAdmin.
2. Create a database named `zepto_analysis`.
3. Execute the table creation SQL script.
4. Import the CSV dataset into the raw table.
5. Run the data exploration queries.
6. Execute the data cleaning script.
7. Run the business analysis queries.
8. Review the query results and insights.

