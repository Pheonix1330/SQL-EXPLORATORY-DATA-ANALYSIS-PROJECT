/* Data exploration in SQL (often called Exploratory Data Analysis, or EDA) is the process of querying a database to understand 
its structure, check data quality, and uncover patterns before building reports or models */
-- Explore All Objects in the Database
SELECT * FROM INFORMATION_SCHEMA.TABLES

-- Explore All Columns in the Database
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME='fact_sales'
