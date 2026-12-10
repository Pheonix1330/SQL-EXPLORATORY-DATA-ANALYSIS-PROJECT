-- PROPORTIONAL ANALYSIS
-- Analyze how an individual part is performing compared to the overall,
-- allowing us to understand which category has the greatest impact on the business.

-- Which categories contribute the most to overall sales?
WITH category_sales AS (
SELECT
p.category AS category,
SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
ON f.product_key=p.product_key
GROUP BY p.category)
SELECT
category,
total_sales,
SUM(total_sales) OVER() AS overall_sales,
CONCAT(ROUND(CAST(total_sales AS FLOAT)/ SUM(total_sales) OVER()*100,2),'%') AS percetage_in_total
FROM category_sales
ORDER BY total_sales DESC
