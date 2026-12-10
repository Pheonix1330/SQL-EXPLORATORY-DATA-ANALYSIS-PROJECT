/* Dimension exploration in SQL is the process of inspecting categorical, descriptive, and date columns
during (EDA) to understand how your data can be grouped, filtered, and segmented. Unlike measures 
(numeric values you aggregate like revenue or quantity), dimensions provide the qualitative context—such as 
who, what, where, and when. */
-- Identifying the unique values (or categories) in each dimension.
-- Recognizing how data might be grouped or segmented which is useful for later analysis.

-- Explore All Countries our customers come from.
SELECT DISTINCT country FROM gold.dim_customers
-- Explore All Categories "The major Divisions"
SELECT DISTINCT category,subcategory,product_name FROM gold.dim_products
ORDER BY 1,2,3
