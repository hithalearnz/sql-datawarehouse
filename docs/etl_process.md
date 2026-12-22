# ETL Process Documentation

## Overview

The warehouse uses SQL-based data extraction, loading and transformation processes to convert raw CRM and ERP datasets into business-ready information.

## Bronze Ingestion

Stored Procedure: bronze.load_bronze

### Processing Steps

1. Initialize execution-time variables.
2. Truncate the target Bronze table.
3. Import CSV data using BULK INSERT.
4. Skip CSV header rows.
5. Record execution duration.
6. Handle execution errors using TRY...CATCH.
7. Repeat for all six source files.

### Loading Configuration

| Parameter | Value |
|---|---|
| FIRSTROW | 2 |
| FIELDTERMINATOR | Comma |
| Loading option | TABLOCK |
| Loading strategy | Full refresh |

## Silver Transformation

Stored Procedure: silver.load_silver

### Customer Transformation

- Remove duplicate customer records using ROW_NUMBER().
- Retain the latest customer record.
- Remove unwanted whitespace using TRIM().
- Standardize gender and marital status.
- Exclude records with missing customer identifiers.

### Product Transformation

- Extract category identifiers using SUBSTRING().
- Standardize category keys using REPLACE().
- Replace missing product costs using ISNULL().
- Standardize product line descriptions.
- Calculate product end dates using LEAD().

### Sales Transformation

- Convert integer-based dates into DATE values.
- Handle invalid and missing dates.
- Validate sales amounts against quantity multiplied by price.
- Recalculate inconsistent sales amounts.
- Derive missing or invalid prices where possible.

### ERP Transformation

- Remove unnecessary customer identifier prefixes.
- Standardize country and gender values.
- Handle invalid birth dates.
- Integrate product category information.

## Gold Transformation

- Integrate Silver datasets using LEFT JOIN.
- Generate surrogate keys using ROW_NUMBER().
- Apply business-friendly column names.
- Create dimension and fact views.

## Audit and Monitoring

- Execution start time.
- Execution end time.
- Loading duration.
- SQL error information.
- Warehouse record creation timestamps.

## Loading Strategy

The current implementation uses full-refresh processing. Incremental loading, change data capture and automated orchestration are potential future enhancements.
