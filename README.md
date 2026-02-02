#  Indexing and Query Performance Optimization

## Objective
To analyze query performance and understand how indexing improves execution speed using EXPLAIN.

## Tools
- MySQL Workbench


## Description
This task demonstrates the impact of indexes on query performance by comparing execution plans before and after indexing.

## Queries

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    joining_date DATE
);

INSERT INTO employees VALUES
(1, 'Asha', 'HR', 40000, '2021-01-10'),
(2, 'Rahul', 'IT', 60000, '2020-03-15'),
(3, 'Kiran', 'IT', 55000, '2019-07-20'),
(4, 'Neha', 'Finance', 50000, '2022-02-01');

SELECT * FROM employees WHERE department = 'IT';

EXPLAIN SELECT * FROM employees WHERE department = 'IT';

CREATE INDEX idx_department ON employees(department);

SELECT * FROM employees WHERE department = 'IT';

EXPLAIN SELECT * FROM employees WHERE department = 'IT';

## Index Types
Clustered Index:
Defines the physical order of data. Only one per table.

Non-Clustered Index:
Separate structure pointing to table rows. Multiple allowed.

## Outcome
Improved understanding of indexing and query performance optimization.
