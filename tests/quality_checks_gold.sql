/*
===============================================================================
Quality Checks: Gold Layer
===============================================================================

Script Purpose:
    This script performs quality checks to validate the integrity,
    consistency and accuracy of the Gold layer.

    Quality Checks:
        - Uniqueness of surrogate keys in dimension views.
        - Referential integrity between fact and dimension views.
        - Connectivity of the dimensional data model.

Expected Result:
    All quality check queries should return zero records.

Author: Harshitha Venkatesh
===============================================================================
*/

USE DataWarehouse;
GO

-- =============================================================================
-- Checking gold.dim_customers
-- =============================================================================

-- Check for duplicate customer surrogate keys
-- Expected Result: No Records

SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;


-- =============================================================================
-- Checking gold.dim_products
-- =============================================================================

-- Check for duplicate product surrogate keys
-- Expected Result: No Records

SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;


-- =============================================================================
-- Checking gold.fact_sales
-- =============================================================================

-- Check the connectivity between fact and dimension views
-- Expected Result: No Records

SELECT *
FROM gold.fact_sales f

LEFT JOIN gold.dim_customers c
    ON c.customer_key = f.customer_key

LEFT JOIN gold.dim_products p
    ON p.product_key = f.product_key

WHERE p.product_key IS NULL
   OR c.customer_key IS NULL;
