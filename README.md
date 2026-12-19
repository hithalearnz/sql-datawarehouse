
# Sales Data Warehouse and Monthly Revenue Analysis

**Harshitha Venkatesh** · SQL Server · T-SQL · Dimensional modelling

How much revenue does each product category generate each month, and can I trust the totals after combining two systems?

The CRM records individual sales, while the ERP holds the product categories. This warehouse brings six CSV files together in SQL Server. My analysis pairs a monthly category report with a check that compares sales totals and line counts before and after the joins.

## Reporting decisions

- **Keep one row per sales line.** This lets me split an order across product categories while counting the order only once in the overall total.
- **Keep missing categories visible.** A sale still contributes to revenue when its product details are missing.
- **Check both rows and money.** A duplicate match can inflate revenue. A missing line and a duplicated line can also cancel each other out in a row count.

## How the data moves

The warehouse uses the Medallion pattern to separate raw imports, cleaning rules and reporting. The Gold layer uses a star schema so analysts can group sales by product or customer attributes.

```mermaid
flowchart TD
    CRM["CRM · customers, products, sales"] --> B["Bronze · six source tables"]
    ERP["ERP · demographics, locations, categories"] --> B
    B --> S["Silver · clean and align records"]
    S --> C["gold.dim_customers"]
    S --> P["gold.dim_products"]
    S --> F["gold.fact_sales"]
    C -->|customer_key| F
    P -->|product_key| F
```

| Layer | What happens | Example |
| --- | --- | --- |
| Bronze | Import each CSV into its own table with `BULK INSERT`. | Keep the original customer identifiers so a mismatch can be traced back to its source. |
| Silver | Clean values and align identifiers across systems. | Rank CRM customer records by creation date, standardise country codes and recalculate inconsistent sales amounts where possible. |
| Gold | Combine the cleaned records into three reporting views. | Attach the ERP category to each current product and connect each sales line to its product and customer. |

## Source files

| System | Files | What they contribute |
| --- | --- | --- |
| CRM | `cust_info.csv`, `prd_info.csv`, `sales_details.csv` | Customer records, products, order dates, quantities and sales amounts |
| ERP | `cust_az12.csv`, `loc_a101.csv`, `px_cat_g1v2.csv` | Customer demographics, country, product category and subcategory |

## Reporting model

| View | What one row represents | Useful columns |
| --- | --- | --- |
| `gold.fact_sales` | One sales line | `order_number`, `order_date`, `customer_key`, `product_key`, `quantity`, `sales_amount` |
| `gold.dim_customers` | One customer | `customer_key`, `customer_id`, `country` |
| `gold.dim_products` | One current product | `product_key`, `product_name`, `category`, `subcategory` |

**Counting orders correctly** — An order containing three products can appear on three sales lines. Use `COUNT(DISTINCT order_number)` to count orders. An order spanning two categories counts once in each, so adding those category counts can overstate the overall order count.

**Historical limitation** — The product view selects rows with no end date. A sales report therefore uses the current product classification. It cannot establish which category a product belonged to on the purchase date.

## Sales analysis and validation

### Which categories generated the most sales each month?

I use a left join to keep sales with missing product details in the report. They appear under `Unclassified`, which makes the value of those sales visible. I group dated sales by the first day of each month to keep years separate.

```sql
SELECT
    DATEFROMPARTS(YEAR(s.order_date), MONTH(s.order_date), 1) AS sales_month,
    COALESCE(p.category, 'Unclassified') AS category,
    SUM(CAST(s.sales_amount AS decimal(19, 2))) AS total_sales,
    COUNT(DISTINCT s.order_number) AS orders
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
    ON s.product_key = p.product_key
WHERE s.order_date IS NOT NULL
GROUP BY
    DATEFROMPARTS(YEAR(s.order_date), MONTH(s.order_date), 1),
    COALESCE(p.category, 'Unclassified')
ORDER BY sales_month, total_sales DESC, category;
```

### Did the joins change the sales total?

Compare the cleaned sales lines with the reporting view before publishing a report.

```sql
SELECT 'Silver' AS layer, COUNT_BIG(*) AS sales_lines,
       SUM(CAST(sls_sales AS decimal(19, 2))) AS total_sales
FROM silver.crm_sales_details
UNION ALL
SELECT 'Gold', COUNT_BIG(*),
       SUM(CAST(sales_amount AS decimal(19, 2)))
FROM gold.fact_sales;
```

For the same refresh, both rows should agree on line count and sales total. If Gold contains extra lines, check whether a customer or product matched multiple dimension rows. Matching totals alone cannot reveal missing dimension keys, so also review the Gold quality checks.

## Local setup

> [!WARNING]
> The initialisation script drops and recreates an existing database named `DataWarehouse`. Use a disposable SQL Server instance. The Bronze and Silver loaders also replace their target tables’ contents on each run.

1. Open the project in a local SQL Server environment using SQL Server Management Studio (SSMS). Locate the `01_datasets`, `03_scripts` and `04_tests` folders in the project root.
2. Place the datasets under `C:\sql\dwh_project\01_datasets\` or edit the six source paths in `03_scripts/bronze/proc_load_bronze.sql`. The SQL Server service must be able to read the files.
3. Open `03_scripts/init_database.sql` in SSMS. Check the target instance before running it. Select `DataWarehouse` for the remaining scripts.
4. Run the following files and commands in order. Script paths in this table are relative to `03_scripts/`.

| Step | Script or command |
| --- | --- |
| Create Bronze tables | `bronze/ddl_bronze.sql` |
| Define and run the import | Run `bronze/proc_load_bronze.sql`, then execute `EXEC bronze.load_bronze;` |
| Create Silver tables | `silver/ddl_silver.sql` |
| Define and run the transformations | Run `silver/proc_load_silver.sql`, then execute `EXEC silver.load_silver;` |
| Check the cleaned records | Run `04_tests/quality_checks_silver.sql` from the repository root and review the results. |
| Create the reporting views | `gold/ddl_gold.sql` |
| Check the reporting model | Run `04_tests/quality_checks_gold.sql` from the repository root. Investigate duplicate dimension keys and unmatched sales lines. |

## Acknowledgement

The sample data and warehouse implementation follow [Data with Baraa’s SQL Data Warehouse project](https://github.com/DataWithBaraa/sql-data-warehouse-project).
