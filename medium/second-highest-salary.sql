-- Problem: Second Highest Salary
-- Difficulty: Medium
-- Source: DataLemur
-- Link: https://datalemur.com/questions/sql-second-highest-salary

-- Solution:

1st Approach :
WITH cte AS (
SELECT 
  salary,
  DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employee  
)
SELECT 
  DISTINCT salary AS second_highest_salary
FROM cte 
WHERE salary_rank= 2

2nd Approach:
SELECT 
  MAX(salary) AS second_highest_salary
FROM employee 
WHERE salary < (SELECT 
  DISTINCT MAX(salary)
FROM employee)

  

 
