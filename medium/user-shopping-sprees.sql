-- Problem: User Shopping Sprees
-- Difficulty: Medium
-- Source: DataLemur
-- Link: https://datalemur.com/questions/amazon-shopping-spree

-- Solution:
WITH cte AS (
SELECT *,
  EXTRACT(DAY FROM transaction_date ) AS day,
  ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY transaction_date),
  EXTRACT(DAY FROM transaction_date )  - 
  ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY transaction_date) AS day_subtract
FROM transactions
)
SELECT 
  user_id
FROM cte 
GROUP BY user_id 
HAVING COUNT(user_id) >=3
ORDER BY user_id ASC
  
