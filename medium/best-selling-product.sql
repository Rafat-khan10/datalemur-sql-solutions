-- Problem: Best-Selling Product
-- Difficulty: Medium
-- Source: DataLemur
-- Link: https://datalemur.com/questions/best-selling-products

-- Solution:

WITH cte AS (
SELECT 
  p.category_name,
  p.product_name,
  SUM(s.sales_quantity) AS total_sales_quantity,
  SUM(s.rating) AS total_rating
FROM products AS p 
INNER JOIN product_sales AS s 
ON p.product_id = s.product_id
GROUP BY p.category_name,p.product_name
),cte2 AS (
SELECT 
  category_name,
  product_name,
  DENSE_RANK() OVER(
  PARTITION BY category_name 
  ORDER BY total_sales_quantity DESC,total_rating DESC,category_name ASC
  ) AS product_rank
FROM cte 
)
SELECT
  category_name,
  product_name
FROM cte2 
WHERE product_rank = 1
