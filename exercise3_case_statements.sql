-- Databricks notebook source
---1.products
Select*
From june_intake.exercises.exercise_3_products_db;

Select product_name,
    price,
    CASE
        WHEN price > 1000 THEN 'Expensive'
        WHEN price between 100 and 1000 THEN 'Mid-range'
        WHEN price < 100 THEN 'Budget'
        ELSE 'unkown'
        END AS price_category
From june_intake.exercises.exercise_3_products_db;

---2.orders
Select*
From june_intake.exercises.exercise_3_orders_db;

Select customer_name,
        amount,
    CASE
        WHEN amount >= 1000 THEN 'High Value'
        WHEN amount between 500 and 999.99 THEN 'Medium Value'
        WHEN amount <500 THEN 'Low Value'
        ELSE 'unknown'
        END AS order_value_category
From june_intake.exercises.exercise_3_orders_db;

---3.employees
Select emp_name,
        department,
        salary,
    CASE
        WHEN department = 'IT' and salary > 80000 THEN 'Senior IT'
        WHEN department = 'HR' and salary > 55000 THEN 'Experience HR'
        ELSE 'Staff'
        END AS position_level
From june_intake.exercises.exercise_3_employees_db;

---4.students
Select student_name,
        score,
    CASE
        WHEN score >= 90 THEN 'A'
        WHEN score between '80' AND '89' THEN 'B'
        WHEN score between '70' and '79' THEN 'C'
        WHEN score between'60' and '69' THEN 'D'
        WHEN score < '60' THEN 'F'
        ELSE 'unkown'
        END AS grade
From june_intake.exercises.exercise_3_employees_db;

