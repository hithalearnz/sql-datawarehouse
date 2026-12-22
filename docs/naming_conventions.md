# Naming Conventions

## General Standards

- Use snake_case for database objects and columns.
- Use meaningful and descriptive names.
- Avoid spaces and unnecessary special characters.
- Use consistent naming across all warehouse layers.
- Use uppercase SQL keywords for readability.

## Schema Naming

| Schema | Purpose |
|---|---|
| bronze | Raw source data |
| silver | Cleaned and transformed data |
| gold | Business-ready analytical data |

## Bronze and Silver Table Naming

Pattern: source_system_entity

Examples:

- crm_cust_info
- crm_prd_info
- crm_sales_details
- erp_cust_az12
- erp_loc_a101
- erp_px_cat_g1v2

## Gold View Naming

Pattern: category_entity

| Prefix | Purpose | Example |
|---|---|---|
| dim_ | Dimension | dim_customers |
| fact_ | Fact | fact_sales |
| report_ | Analytical report | report_customers |

## Column Naming

| Convention | Example |
|---|---|
| Surrogate key | customer_key |
| Business identifier | customer_id |
| Date attribute | order_date |
| Numeric measure | sales_amount |
| Audit metadata | dwh_create_date |

## Stored Procedure Naming

Pattern: load_layer

Examples:

- bronze.load_bronze
- silver.load_silver

## Script Naming

| Script | Purpose |
|---|---|
| init_database.sql | Database initialization |
| ddl_bronze.sql | Bronze table creation |
| proc_load_bronze.sql | Bronze ingestion |
| ddl_silver.sql | Silver table creation |
| proc_load_silver.sql | Silver transformation |
| ddl_gold.sql | Gold view creation |
| quality_checks_silver.sql | Silver validation |
| quality_checks_gold.sql | Gold validation |
