# Data Warehouse Architecture

## Overview

The Sales Data Warehouse implements a Medallion Architecture using Microsoft SQL Server. The architecture consists of three layers: Bronze, Silver and Gold.

## Bronze Layer

- Stores raw data from CRM and ERP source systems.
- Imports six CSV files using BULK INSERT.
- Preserves original source data structures.
- Implements full-refresh loading using TRUNCATE and INSERT.
- Includes stored procedures with execution-time logging.

## Silver Layer

- Cleans and standardizes raw data.
- Removes duplicate records.
- Handles missing and invalid values.
- Performs data normalization and enrichment.
- Includes audit timestamps for ingestion tracking.

## Gold Layer

- Provides business-ready analytical datasets.
- Implements a Star Schema dimensional model.
- Integrates customer, product and sales information.
- Supports business intelligence, reporting and analytical queries.

## Architecture Approach

| Component | Approach |
|---|---|
| Data architecture | Medallion Architecture |
| Data modeling | Kimball dimensional modeling |
| Data integration | ETL |
| Loading strategy | Full refresh |
| Database | Microsoft SQL Server |
| Source systems | CRM and ERP |
| Consumption | SQL analytics, BI and reporting |

## Project Scope

The project focuses on structured sales data integration, data quality improvement and analytical reporting. Historical warehouse snapshots and incremental loading are outside the current scope.
