-- Databricks notebook source
---1.COUNT() Function
Select Count (id) AS total_number_of_employees
From june_intake.exercises.exercise2_employees;

---2.SUM() Function
Select sum(salary) AS total_salary
From june_intake.exercises.exercise2_employees
WHERE department = 'IT';
---3.AVG() Function
Select AVG(salary) AS average_salary
From june_intake.exercises.exercise2_employees
WHERE department = 'HR';

---4.MIN() and MAX() Functions
Select MIN(salary) AS lowest_salary,
        MAX(salary) AS highest_salary
From june_intake.exercises.exercise2_employees;  

---5.GROUP BY Statement
Select department,
        SUM(salary) AS total_salary
From june_intake.exercises.exercise2_employees
Group By department
Order by SUM(salary) DESC;

---6.GROUP BY and COUNT()
Select city,
count(id) AS total_employees
From june_intake.exercises.exercise2_employees
Group by city;
