# SQL Data Analysis Portfolio

A small portfolio of SQL analyses covering aviation operations and thyroid-cancer case data. The repository contains query scripts and a supporting thyroid analysis report.

## Projects

### Airlines Data Analysis

Explores flight distance, airtime, departure delays, on-time performance, and flight volume using a `flights` table.

- Script: [`Airlines Data Analysis.sql`](Airlines%20Data%20Analysis.sql)
- Main analyses: longest flights, average airtime by carrier, departure delays by weekday and origin, on-time percentage, and busiest hours.

### Thyroid Case Analysis

Explores patient counts by thyroid function, risk, smoking history, recurrence, clinical stage, and treatment response using a `Thyroid_Diff` table.

- Script: [`Thyroid Case Using SQL.sql`](Thyroid%20Case%20Using%20SQL.sql)
- Supporting report: [`Analysis Thyroid using SQL.pdf`](Analysis%20Thyroid%20using%20SQL.pdf)

## Repository contents

```text
.
├── Airlines Data Analysis.sql
├── Analysis Thyroid using SQL.pdf
├── README.md
└── Thyroid Case Using SQL.sql
```

## Running the queries

The scripts expect tables named `flights` and `Thyroid_Diff`; the corresponding datasets and table definitions are not included in this repository. Load the datasets into a SQL database, adjust identifier quoting or syntax for your database engine if needed, then run the relevant script in a SQL client such as DBeaver.

The thyroid script references patient-level fields. Use an appropriately authorized, de-identified dataset and follow applicable privacy requirements.

## Tools

- SQL
- DBeaver

## Contact

- Email: [imam0299@gmail.com](mailto:imam0299@gmail.com)
- LinkedIn: [Imam Santoso](https://www.linkedin.com/in/imamsantoso10/)
