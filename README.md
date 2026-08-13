# SQL QA Validation — Employee Management Database

## 📌 Project Overview

This project demonstrates database testing and SQL validation skills using a simulated Employee Management Database.

The project was created to practice backend data validation from a QA perspective, including data retrieval, filtering, sorting, aggregation, JOIN validation, data integrity checks, and negative testing.

## 🎯 Testing Objective

The objective was to validate employee and department data using SQL queries and identify potential data-quality or integrity issues.

## 🛠️ Tools & Technologies

- SQLite
- SQL
- VS Code
- Git
- GitHub

## 🗄️ Database Structure

### Departments

| Column | Type | Description |
|---|---|---|
| department_id | INTEGER | Unique department identifier |
| department_name | TEXT | Department name |

### Employees

| Column | Type | Description |
|---|---|---|
| employee_id | INTEGER | Unique employee identifier |
| employee_name | TEXT | Employee name |
| email | TEXT | Employee email |
| department_id | INTEGER | Department reference |
| salary | REAL | Employee salary |
| status | TEXT | Active / Inactive |

## 🧪 Test Coverage

The project contains **20 SQL test cases** covering:

- SELECT queries
- WHERE filtering
- ORDER BY sorting
- COUNT validation
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- BETWEEN
- IN / NOT IN
- IS NULL
- AVG
- MIN / MAX
- Subqueries
- Duplicate detection
- Missing-data detection
- Invalid-value detection
- Data-integrity validation
- Negative testing
- Business-rule validation

## 📊 Test Execution Results

| Metric | Result |
|---|---:|
| Total Test Cases | 20 |
| Passed | 20 |
| Failed | 0 |
| Pass Rate | 100% |

## 🔍 QA Validation Examples

### Data Validation

Validated active and inactive employee records and employee counts.

### Relationship Validation

Used JOIN queries to verify employee-to-department relationships.

### Data Integrity

Checked for:

- Duplicate employee IDs
- Duplicate email addresses
- Invalid department references
- Missing required values
- Invalid salaries
- Invalid employee statuses

### Business Rule Validation

Validated salary ranges and identified the highest- and lowest-paid employees.

## 📁 Project Structure

```text
sql-qa-validation/
│
├── README.md
│
├── database/
│   └── employee_management.db
│
├── queries/
│   └── SQL_Test_Queries.sql
│
├── docs/
│   └── SQL_Test_Summary.md
│
└── test-evidence/