# Project Execution Guide

## Prerequisites

- Microsoft SQL Server
- SQL Server Management Studio
- Six CRM and ERP CSV files
- Database creation permissions
- SQL Server access to the CSV file locations

## Step 1: Initialize Database

Execute:

scripts/init_database.sql

This creates the DataWarehouse database and Bronze, Silver and Gold schemas.

Warning: The initialization script drops the existing database if present. Run it only when a complete database reset is intended.

## Step 2: Create Bronze Tables

Execute:

scripts/bronze/ddl_bronze.sql

## Step 3: Load Bronze Data

Execute:

scripts/bronze/proc_load_bronze.sql

Then run:

EXEC bronze.load_bronze;

Verify that all six CSV files have been imported successfully.

## Step 4: Create Silver Tables

Execute:

scripts/silver/ddl_silver.sql

## Step 5: Load Silver Data

Execute:

scripts/silver/proc_load_silver.sql

Then run:

EXEC silver.load_silver;

## Step 6: Validate Silver Data

Execute:

tests/quality_checks_silver.sql

Investigate unexpected results before proceeding.

## Step 7: Create Gold Views

Execute:

scripts/gold/ddl_gold.sql

## Step 8: Validate Gold Data

Execute:

tests/quality_checks_gold.sql

## Step 9: Explore Analytical Data

Run analytical queries against:

- gold.dim_customers
- gold.dim_products
- gold.fact_sales

## Refresh Process

For routine data refreshes:

1. Execute bronze.load_bronze.
2. Execute silver.load_silver.
3. Execute Silver quality checks.
4. Execute Gold quality checks.
5. Refresh connected analytical reports.

Gold views reflect the underlying Silver data without requiring a separate loading procedure.

## Troubleshooting

| Error | Possible Cause | Resolution |
|---|---|---|
| Msg 2760 | Missing schema or permissions | Verify database and schema |
| Msg 4701 | Missing table or permissions | Execute DDL script and verify access |
| Msg 4861 | CSV file inaccessible | Verify file path and SQL Server permissions |
| Msg 4864 | Data conversion error | Verify CSV values and column data types |
| Msg 207 | Invalid column name | Verify target table structure |

## Project Reference

Data with Baraa — SQL Data Warehouse Project

https://github.com/DataWithBaraa/sql-data-warehouse-project

Documentation adapted and maintained by Harshitha Venkatesh.
