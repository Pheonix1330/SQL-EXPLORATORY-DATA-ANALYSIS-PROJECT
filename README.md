# SQL-EXPLORATORY-DATA-ANALYSIS-PROJECT


This project uses **SQL Server** to explore and analyze sales data. It includes SQL scripts for Exploratory Data Analysis (EDA), advanced analytics, and customer and product reports.

## Project Files

```text
DataWarehouseAnalytics/
│
├── DataWarehouseAnalytics.bak
├── flat_files/
│   ├── dim_customers.csv
│   ├── dim_products.csv
│   └── fact_sales.csv
│
├── DATABASE EXPLORATION.sql
├── DIMENSIONS EXPLORATION.sql
├── DATE RANGE EXPLOARATION.sql
├── MEASURES EXPLORATIONS.sql
├── MAGNITUDE ANALYSIS.sql
├── RANKING ANALYSIS.sql
├── CHANGE OVER TIME ANALYSIS.sql
├── CUMULATIVE ANALYSIS.sql
├── PERFORMANCE ANALYSIS.sql
├── PART TO WHOLE ANALYSIS.sql
├── DATA SEGMENTATION ANALYSIS.sql
├── CUSTOMER REPORT.sql
└── PRODUCT REPORT.sql
```

## Database Setup

You can connect the data to SQL Server in either of these ways.

### Option 1: Restore the backup

1. Open SQL Server Management Studio (SSMS).
2. Right-click **Databases** and select **Restore Database**.
3. Select `DataWarehouseAnalytics.bak`.
4. Restore the database.
5. Open the restored database and check the tables.

### Option 2: Import the CSV files

1. Create a database named `DataWarehouseAnalytics`.
2. Create a schema named `gold`.
3. Import the three CSV files into SQL Server.
4. Use these table names:

| CSV file | SQL Server table |
|---|---|
| `dim_customers.csv` | `gold.dim_customers` |
| `dim_products.csv` | `gold.dim_products` |
| `fact_sales.csv` | `gold.fact_sales` |

**Note:** Choose either the backup restore or CSV import method. You do not need to use both.

## Project Analysis

### Exploratory Data Analysis (EDA)

1. Database Exploration
2. Dimensions Exploration
3. Date Range Exploration
4. Measures Exploration
5. Magnitude Analysis
6. Ranking Analysis

### Advanced Analytics

7. Change Over Time Analysis
8. Cumulative Analysis
9. Performance Analysis
10. Part-to-Whole Analysis
11. Data Segmentation
12. Customer Report
13. Product Report

## Reports

The project includes two SQL reporting views:

- **Customer Report** – summarizes customer details and purchasing activity.
- **Product Report** – summarizes product details and sales performance.

## Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL (T-SQL)
- CSV files

## How to Run

1. Set up the database using either setup option above.
2. Open the SQL scripts in SSMS.
3. Select the `DataWarehouseAnalytics` database.
4. Execute the scripts to perform the analysis.
5. Run the customer and product report scripts to create the reporting views.

---
