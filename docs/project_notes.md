# Project Notes

## Development Environment

The development environment is intended for building and testing dbt models before promotion to production.

## Production Environment

The production environment should run scheduled dbt jobs after code has been reviewed and merged.

## Job Configuration

Recommended dbt Cloud job commands:

```bash
dbt seed
dbt run
dbt test
dbt docs generate
```

## ELT Workflow

This project follows an ELT pattern:

1. Load raw CSV seed data into Snowflake raw schemas.
2. Use staging models to clean and standardize column names.
3. Use intermediate models to combine payment and order logic.
4. Use mart models to create business-ready fact and dimension tables.
5. Run dbt tests to validate model quality before use in reporting.
6. Generate dbt documentation to expose lineage and model definitions.

## GitHub Workflow

GitHub is used as the source of truth for:

- SQL model changes
- schema and source YAML documentation
- dbt tests
- semantic layer definitions
- project notes and setup scripts

Pull requests should be reviewed before changes are merged into the production branch.

## Screenshot Checklist

Add screenshots showing:

- Snowflake warehouse and schemas
- dbt Cloud environment configuration
- dbt Cloud job configuration
- Successful dbt run
- dbt docs lineage graph
