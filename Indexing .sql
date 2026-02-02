-- Step 1: Create table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    joining_date DATE
);

-- Step 2: Insert sample data
INSERT INTO employees VALUES
(1, 'Asha', 'HR', 40000, '2021-01-10'),
(2, 'Rahul', 'IT', 60000, '2020-03-15'),
(3, 'Kiran', 'IT', 55000, '2019-07-20'),
(4, 'Neha', 'Finance', 50000, '2022-02-01');

-- Step 3: Query WITHOUT index
SELECT * FROM employees WHERE department = 'IT';

-- Step 4: Analyze query plan without index
EXPLAIN SELECT * FROM employees WHERE department = 'IT';

-- Step 5: Create index
CREATE INDEX idx_department ON employees(department);

-- Step 6: Query WITH index
SELECT * FROM employees WHERE department = 'IT';

-- Step 7: Analyze query plan with index
EXPLAIN SELECT * FROM employees WHERE department = 'IT';
