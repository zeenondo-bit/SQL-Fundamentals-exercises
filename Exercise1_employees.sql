-- ============================================================
-- BrightLearn Exercise 1: SQL Fundamentals (SELECT & Filtering)
-- Table: employees (5 rows: id, first_name, last_name,
--        department, salary, hire_date, city)
-- Expected output for each query is shown in the comments.
-- ============================================================


-- 01. Retrieve all columns from the employees table
SELECT *
FROM employees;

-- Output:
-- id | first_name | last_name | department | salary | hire_date  | city
-- 1  | Alice      | Green     | IT         | 70000  | 2020-01-10 | Johannesburg
-- 2  | Brian      | Lee       | HR         | 45000  | 2019-03-22 | Cape Town
-- 3  | Cathy      | Zulu      | Finance    | 65000  | 2018-07-18 | Durban
-- 4  | David      | Mokoena   | Marketing  | 50000  | 2021-11-05 | Pretoria
-- 5  | Eva        | Naidoo    | IT         | 72000  | 2017-09-30 | Johannesburg


-- 02. Find all unique departments
SELECT DISTINCT department
FROM employees;

-- Output (4 rows; IT appears twice in the table but only once here):
-- department
-- IT
-- HR
-- Finance
-- Marketing
-- Note: without ORDER BY, the row order is not guaranteed.


-- 03. Retrieve first and last names ordered by salary descending
SELECT first_name,
       last_name
FROM employees
ORDER BY salary DESC;

-- Output (salary is used to sort but is not shown):
-- first_name | last_name
-- Eva        | Naidoo      -- 72000
-- Alice      | Green       -- 70000
-- Cathy      | Zulu        -- 65000
-- David      | Mokoena     -- 50000
-- Brian      | Lee         -- 45000


-- 04. Retrieve the top 3 highest-paid employees
SELECT id,
       first_name,
       last_name,
       salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Output:
-- id | first_name | last_name | salary
-- 5  | Eva        | Naidoo    | 72000
-- 1  | Alice      | Green     | 70000
-- 3  | Cathy      | Zulu      | 65000


-- 05. Find employees in the IT department
SELECT id,
       first_name,
       last_name,
       department
FROM employees
WHERE department = 'IT';

-- Output:
-- id | first_name | last_name | department
-- 1  | Alice      | Green     | IT
-- 5  | Eva        | Naidoo    | IT


-- 06. Find employees in Finance with salary > 60000
SELECT id,
       first_name,
       last_name,
       department,
       salary
FROM employees
WHERE department = 'Finance'
  AND salary > 60000;

-- Output:
-- id | first_name | last_name | department | salary
-- 3  | Cathy      | Zulu      | Finance    | 65000


-- 07. Find employees in HR or Marketing
SELECT id,
       first_name,
       last_name,
       department
FROM employees
WHERE department = 'HR'
   OR department = 'Marketing';

-- Output:
-- id | first_name | last_name | department
-- 2  | Brian      | Lee       | HR
-- 4  | David      | Mokoena   | Marketing


-- 08. Find employees not in IT
SELECT id,
       first_name,
       last_name,
       department
FROM employees
WHERE NOT department = 'IT';      -- same result as: WHERE department <> 'IT'

-- Output:
-- id | first_name | last_name | department
-- 2  | Brian      | Lee       | HR
-- 3  | Cathy      | Zulu      | Finance
-- 4  | David      | Mokoena   | Marketing
-- Note: rows with a NULL department would also be excluded; there are none here.


-- 09. Find employees in IT, HR, or Finance using IN
SELECT id,
       first_name,
       last_name,
       department
FROM employees
WHERE department IN ('IT', 'HR', 'Finance');

-- Output:
-- id | first_name | last_name | department
-- 1  | Alice      | Green     | IT
-- 2  | Brian      | Lee       | HR
-- 3  | Cathy      | Zulu      | Finance
-- 5  | Eva        | Naidoo    | IT
-- Note: IN is a shorter way of writing department = 'IT' OR department = 'HR' OR department = 'Finance'.


-- 10. Find employees in IT with salary > 65000 and city Johannesburg
SELECT id,
       first_name,
       last_name,
       department,
       salary,
       city
FROM employees
WHERE department = 'IT'
  AND salary > 65000
  AND city = 'Johannesburg';

-- Output:
-- id | first_name | last_name | department | salary | city
-- 1  | Alice      | Green     | IT         | 70000  | Johannesburg
-- 5  | Eva        | Naidoo    | IT         | 72000  | Johannesburg
