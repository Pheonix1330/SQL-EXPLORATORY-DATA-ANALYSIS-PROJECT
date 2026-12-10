/* Cumulative analysis in SQL tracks how a metric aggregates over time or across an ordered sequence—such as
running totals, year-to-date (YTD) revenue, or cumulative counts—without collapsing individual rows */
-- Aggregate the data progressively over time.
-- Helps to understand whether our business is growing or declining.

-- Calculate the total sales per month
-- and the running total of sales over time
SELECT
order_date,
total_sales,
SUM(total_sales) OVER(PARTITION BY YEAR(order_date), MONTH(order_date) ORDER BY order_date
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total,
AVG(avg_price) OVER(PARTITION BY YEAR(order_date), MONTH(order_date) ORDER BY order_date
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS moving_avg
FROM(
SELECT
CAST(order_date AS DATE) AS order_date,
SUM(sales_amount) AS total_sales,
AVG(price) AS avg_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY CAST(order_date AS DATE))t
