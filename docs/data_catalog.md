# Data Catalog

## Overview

This data catalog provides detailed documentation of the Gold layer in the Sales Data Warehouse. It describes the business-ready datasets designed to support analytical reporting, business intelligence and data-driven decision-making.

The Gold layer follows a Star Schema architecture consisting of two dimension tables and one fact table.

---

## 1. gold.dim_customers

**Purpose:** Stores consolidated customer information from CRM and ERP source systems.

**Grain:** One record per customer.

| Column Name | Data Type | Description |
|---|---|---|
| customer_key | BIGINT | Unique surrogate key identifying each customer |
| customer_id | INT | Original customer identifier from the CRM system |
| customer_number | NVARCHAR(50) | Unique customer reference number |
| first_name | NVARCHAR(50) | Customer's first name |
| last_name | NVARCHAR(50) | Customer's last name |
| country | NVARCHAR(50) | Customer's country of residence |
| marital_status | NVARCHAR(50) | Standardized marital status |
| gender | NVARCHAR(50) | Consolidated customer gender |
| birthdate | DATE | Customer's date of birth |
| create_date | DATE | Date when the customer record was created |

**Source Tables:**

- silver.crm_cust_info
- silver.erp_cust_az12
- silver.erp_loc_a101

**Business Applications:**

- Customer segmentation
- Customer demographic analysis
- Geographic sales analysis
- Customer purchasing behaviour

---

## 2. gold.dim_products

**Purpose:** Stores consolidated product information, including product categories, costs and product classifications.

**Grain:** One record per current product.

| Column Name | Data Type | Description |
|---|---|---|
| product_key | BIGINT | Unique surrogate key identifying each product |
| product_id | INT | Original product identifier |
| product_number | NVARCHAR(50) | Unique product reference number |
| product_name | NVARCHAR(50) | Descriptive product name |
| category_id | NVARCHAR(50) | Product category identifier |
| category | NVARCHAR(50) | Primary product category |
| subcategory | NVARCHAR(50) | Product subcategory |
| maintenance | NVARCHAR(50) | Product maintenance requirement |
| cost | INT | Product cost |
| product_line | NVARCHAR(50) | Standardized product line |
| start_date | DATE | Product version start date |

**Source Tables:**

- silver.crm_prd_info
- silver.erp_px_cat_g1v2

**Business Applications:**

- Product performance analysis
- Category-wise revenue analysis
- Product cost analysis
- Product portfolio evaluation

---

## 3. gold.fact_sales

**Purpose:** Stores transactional sales information connected to customer and product dimensions.

**Grain:** One record per source sales order line.

| Column Name | Data Type | Description |
|---|---|---|
| order_number | NVARCHAR(50) | Sales order reference number |
| product_key | BIGINT | Foreign key referencing the product dimension |
| customer_key | BIGINT | Foreign key referencing the customer dimension |
| order_date | DATE | Date when the order was placed |
| shipping_date | DATE | Date when the order was shipped |
| due_date | DATE | Expected order delivery date |
| sales_amount | INT | Total sales amount for the order line |
| quantity | INT | Number of units purchased |
| price | INT | Selling price per unit |

**Source Tables:**

- silver.crm_sales_details
- gold.dim_customers
- gold.dim_products

**Business Applications:**

- Revenue analysis
- Monthly and yearly sales trends
- Customer purchase analysis
- Product profitability analysis
- Sales performance monitoring

---

## Data Quality Standards

- Validate uniqueness of dimension surrogate keys.
- Identify missing customer and product references.
- Standardize categorical values.
- Validate sales amounts, quantities and prices.
- Handle missing and invalid date values.
- Remove duplicate customer records.
- Maintain consistency across CRM and ERP datasets.

## Data Lineage

Data flows through the following architectural layers:

**Source Systems → Bronze Layer → Silver Layer → Gold Layer → Business Analytics**

- **Bronze:** Raw data ingestion from CRM and ERP CSV files.
- **Silver:** Data cleansing, standardization, transformation and enrichment.
- **Gold:** Business-ready dimensional models for analytical reporting.

