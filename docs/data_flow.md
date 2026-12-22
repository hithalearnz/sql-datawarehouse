# Data Flow Documentation

## Source-to-Target Data Flow

The warehouse processes data from six CSV files originating from CRM and ERP source systems.

## CRM Data Flow

| Source File | Bronze Table | Silver Table |
|---|---|---|
| cust_info.csv | bronze.crm_cust_info | silver.crm_cust_info |
| prd_info.csv | bronze.crm_prd_info | silver.crm_prd_info |
| sales_details.csv | bronze.crm_sales_details | silver.crm_sales_details |

## ERP Data Flow

| Source File | Bronze Table | Silver Table |
|---|---|---|
| CUST_AZ12.csv | bronze.erp_cust_az12 | silver.erp_cust_az12 |
| LOC_A101.csv | bronze.erp_loc_a101 | silver.erp_loc_a101 |
| PX_CAT_G1V2.csv | bronze.erp_px_cat_g1v2 | silver.erp_px_cat_g1v2 |

## Silver-to-Gold Data Flow

| Silver Source | Gold Target |
|---|---|
| silver.crm_cust_info | gold.dim_customers |
| silver.erp_cust_az12 | gold.dim_customers |
| silver.erp_loc_a101 | gold.dim_customers |
| silver.crm_prd_info | gold.dim_products |
| silver.erp_px_cat_g1v2 | gold.dim_products |
| silver.crm_sales_details | gold.fact_sales |

The sales fact view also references the customer and product dimension views to obtain surrogate keys.

## Data Processing Sequence

1. Extract source CSV files.
2. Load raw records into Bronze tables.
3. Clean and transform records in Silver.
4. Integrate business entities in Gold.
5. Validate data quality and relationships.
6. Consume analytical views for reporting.
