# Snowflake + dbt Analytics Project

## Project Overview

This repository demonstrates an analytics engineering workflow using Snowflake, dbt, and GitHub. It models a simple e-commerce dataset from raw source tables into staging, intermediate, mart, and semantic layers.

The project is designed to show practical familiarity with ELT workflows, dbt model development, testing, documentation, and version-controlled analytics engineering.

## Tools

- Snowflake for cloud data warehousing
- dbt for SQL-based transformations and documentation
- GitHub for version control
- dbt tests for data quality checks
- dbt Semantic Layer concepts for metric definitions

## Repository Structure

```text
snowflake-dbt-analytics/
├── dbt_project.yml
├── models/
│   ├── staging/
│   ├── intermediate/
│   ├── marts/
│   └── semantic/
├── tests/
├── .github/workflows/
├── seeds/
├── macros/
├── snapshots/
├── docs/
├── screenshots/
└── README.md
```

## Data Model

The project uses a layered analytics engineering structure:

- **Staging models:** clean and rename raw source fields.
- **Intermediate models:** join and prepare reusable business logic.
- **Mart models:** create final analytics tables for reporting.
- **Semantic layer:** define business metrics and dimensions for consistent reporting.

## Models Included

### Staging

- `stg_customers`
- `stg_orders`
- `stg_payments`

### Intermediate

- `int_order_payments`

### Marts

- `fct_orders`
- `dim_customers`

### Semantic Layer

- `orders`: semantic model based on `fct_orders`
- Metrics: `total_revenue`, `order_count`, `average_order_value`

## Tests Included

The project includes both generic dbt tests and custom SQL tests:

- `unique`
- `not_null`
- `relationships`
- `accepted_values`
- custom test for negative payment values
- custom test for completed orders without payment

## Documentation Included

The project includes:

- model and column descriptions in YAML files
- source definitions
- semantic model documentation
- ELT workflow documentation
- Snowflake setup SQL
- screenshot checklist for dbt Cloud and Snowflake evidence

## Business Questions

This project supports questions such as:

- Which customers generate the most revenue?
- What is the order volume and payment value over time?
- Which orders are paid, pending, or refunded?
- How can raw data be transformed into reliable reporting tables?

## Example dbt Workflow

```bash
dbt seed
dbt run
dbt test
dbt docs generate
dbt docs serve
```

## ELT Workflow

1. **Extract and load:** raw customer, order, and payment data is loaded into Snowflake raw tables.
2. **Transform:** dbt models clean, join, and reshape raw data into analytics-ready tables.
3. **Test:** dbt tests validate uniqueness, nulls, relationships, accepted values, and business rules.
4. **Document:** dbt docs generate lineage and model documentation.
5. **Version control:** GitHub tracks SQL changes, documentation, and workflow configuration.
6. **Deploy:** production dbt jobs can run after review and merge.

## Snowflake Setup

The file `docs/snowflake_setup.sql` contains example SQL for creating a warehouse, database, schemas, and role structure.

## Screenshots To Add

Add screenshots to the `screenshots/` folder showing:

- Snowflake database, warehouse, and schemas
- dbt Cloud development environment
- dbt Cloud production job configuration
- Successful dbt run or job execution
- dbt lineage/documentation page

## What This Demonstrates

This project shows practical understanding of:

- Analytics engineering project structure
- SQL transformation logic
- dbt model layering
- Source definitions, schema tests, and custom data tests
- Snowflake warehouse organization
- Version-controlled analytics workflows
- dbt Semantic Layer concepts
- ELT workflow documentation
