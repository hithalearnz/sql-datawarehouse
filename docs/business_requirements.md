# Business Requirements

## Project Objective

Develop a centralized SQL Data Warehouse that consolidates CRM and ERP sales data to support business reporting, customer analysis and product performance evaluation.

## Business Problems

- Data distributed across independent source systems.
- Inconsistent customer and product information.
- Duplicate and incomplete records.
- Limited centralized sales reporting.
- Difficulty analyzing business performance across multiple datasets.

## Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | Import all six CRM and ERP CSV files |
| FR-02 | Preserve raw source data in Bronze |
| FR-03 | Clean and standardize data in Silver |
| FR-04 | Integrate customer and product information |
| FR-05 | Create business-ready Gold views |
| FR-06 | Validate data quality and relationships |
| FR-07 | Support sales and revenue analysis |
| FR-08 | Document warehouse architecture and metadata |

## Business KPIs

| KPI | Definition |
|---|---|
| Total Revenue | SUM(sales_amount) |
| Total Orders | COUNT(DISTINCT order_number) |
| Total Quantity Sold | SUM(quantity) |
| Total Customers | Count of distinct customer identifiers |
| Average Order Value | Total revenue divided by distinct orders |
| Monthly Revenue | Sales amount aggregated by month |
| Revenue Contribution | Segment revenue divided by total revenue |
| Average Selling Price | Total revenue divided by total quantity |

## Analytical Requirements

- Monthly and yearly revenue trends.
- Top-performing products.
- Customer segmentation.
- Geographic sales distribution.
- Product category performance.
- Customer purchasing behaviour.
- Revenue contribution analysis.
- Year-over-year performance comparison.

## Non-Functional Requirements

- Maintainable SQL scripts.
- Consistent naming conventions.
- Repeatable loading processes.
- Data quality validation.
- Execution-time monitoring.
- Clear technical documentation.

## Out of Scope

- Real-time data streaming.
- Incremental data ingestion.
- Historical warehouse snapshots.
- Production-grade orchestration.
- Enterprise access-control implementation.
