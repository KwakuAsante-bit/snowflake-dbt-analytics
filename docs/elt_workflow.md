# ELT Workflow

This project demonstrates a small but realistic ELT workflow using Snowflake, dbt, and GitHub.

## 1. Load

Raw customer, order, and payment data is loaded into Snowflake using dbt seeds.

```bash
dbt seed
```

The seed files represent raw source tables that would normally come from application databases, payment systems, or ingestion tools.

## 2. Stage

Staging models standardize source data:

- rename columns
- cast dates and numeric values
- preserve one-to-one mappings with raw source tables

## 3. Transform

Intermediate models apply reusable business logic. In this project, `int_order_payments` summarizes payment activity by order.

## 4. Model

Mart models create analytics-ready outputs:

- `fct_orders`: order-level fact table
- `dim_customers`: customer-level dimension table

## 5. Test

dbt tests validate data quality:

- unique keys
- non-null fields
- relationships between models
- accepted status values
- custom business-rule tests

## 6. Document

dbt documentation exposes:

- model descriptions
- column descriptions
- source definitions
- lineage graph
- semantic layer definitions

## 7. Deploy

In a production environment, changes should be reviewed in GitHub and deployed using a scheduled dbt Cloud job.
