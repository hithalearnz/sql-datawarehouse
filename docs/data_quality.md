# Data Quality Documentation

## Objective

Ensure the warehouse provides consistent, reliable and business-ready analytical data.

## Data Quality Dimensions

| Dimension | Description |
|---|---|
| Accuracy | Values represent intended business information |
| Completeness | Required information is available |
| Consistency | Values follow common standards |
| Uniqueness | Business identifiers are not duplicated |
| Validity | Values conform to expected formats |
| Referential Integrity | Fact records reference valid dimensions |

## Silver Layer Quality Checks

| Check | Expected Outcome |
|---|---|
| Duplicate customer IDs | No duplicates |
| Missing customer IDs | No invalid records |
| Unwanted whitespace | No unexpected spaces |
| Gender standardization | Consistent categories |
| Marital status standardization | Consistent categories |
| Negative product costs | No invalid costs |
| Product date consistency | Valid date sequences |
| Sales date validity | Valid dates or handled nulls |
| Sales calculation | Sales equals quantity multiplied by price |
| Customer birth dates | No future birth dates |
| Country standardization | Consistent country names |

## Gold Layer Quality Checks

| Check | Expected Outcome |
|---|---|
| Customer surrogate key uniqueness | Zero duplicates |
| Product surrogate key uniqueness | Zero duplicates |
| Customer business key uniqueness | Zero duplicates |
| Product business key uniqueness | Zero duplicates |
| Fact-to-dimension connectivity | No unexpected unmatched records |
| Sales record reconciliation | Silver and Gold counts agree |
| Sales amount consistency | Valid calculations |
| Date consistency | Valid date sequences |

## Quality Check Scripts

- tests/quality_checks_silver.sql
- tests/quality_checks_gold.sql

## Exception Handling

Unexpected records should be investigated at their source. Identified issues should be corrected through appropriate Silver transformations rather than manually changing Gold analytical views.

## Validation Status

Quality checks must be executed after each warehouse refresh. Actual results should be recorded before confirming successful validation.
