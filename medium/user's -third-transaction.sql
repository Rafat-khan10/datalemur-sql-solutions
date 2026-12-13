-- Problem: User's Third Transaction
-- Difficulty: Medium
-- Source: DataLemur
-- Link: https://datalemur.com/questions/sql-third-transaction

-- Solution:

WITH cte AS (
SELECT 
  *,
  ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY transaction_date ASC) AS transaction_rank
FROM transactions  
)
SELECT 
  user_id ,
  spend,
  transaction_date
FROM cte 
WHERE transaction_rank =3
