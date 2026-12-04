# SQL QA Validation — Employee Management Database

This project contains SQL-based checks for a sample employee management database. It is intended to demonstrate how QA engineers inspect records, relationships, data quality, and simple business rules using SQLite.

## Database

The sample database is stored at `database/employee_management.db`.

Main tables:

- `departments`: `department_id`, `department_name`
- `employees`: `employee_id`, `employee_name`, `email`, `department_id`, `salary`, `status`

## Run the queries

Python 3 is sufficient; the runner uses the standard-library `sqlite3` module.

```bash
python scripts/run_queries.py
```

To print the rows returned by each query:

```bash
python scripts/run_queries.py --show-rows
```

To use another SQLite database:

```bash
python scripts/run_queries.py --database path/to/your.db
```

The runner reads `queries/SQL_Test_Queries.sql`, executes each labelled statement, reports the number of returned rows, and exits with a non-zero status if a query fails to execute.

## Query coverage

The 20 queries cover:

- Active and inactive employee filtering
- Salary sorting, ranges, averages, minimums, and maximums
- Employee and department counts
- Employee-to-department joins
- Invalid department references
- Duplicate IDs and email addresses
- Missing required values
- Unexpected employee statuses and invalid salary values
- Basic business-rule checks

## Important distinction

Most statements are diagnostic SELECT queries. A query that executes successfully is not automatically proof that the underlying data is correct: for example, duplicate-detection queries should ideally return zero rows, while employee-list queries are expected to return records. Review the returned data against the expected business rules before recording a PASS or FAIL.

The previous summary file contains an example execution record. Run the script against the current database before reporting fresh test results.

## Project structure

```text
database/
  employee_management.db
queries/
  SQL_Test_Queries.sql
scripts/
  run_queries.py
docs/
  SQL_Test_Summary.md
README.md
```
