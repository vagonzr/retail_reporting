-- ============================================
-- Data KPI Script
-- Project: Retail Reporting
-- Description: GET general KPI
-- ============================================

-- General KPIs
CREATE OR REPLACE VIEW vw_totals_kpi AS
SELECT 
    SUM(revenue_usd) AS total_revenue,
    COUNT(DISTINCT order_number) AS total_orders,
    SUM(profit_usd) AS total_profit,
    SUM(quantity) AS units_sold
FROM retail_reporting.vw_sales;

-- Average order value
CREATE OR REPLACE VIEW vw_aov AS
SELECT 
    total_revenue / total_orders AS avg_order_value
FROM retail_reporting.vw_totals_kpi;

-- Revenue by sales channel (physical/online)
CREATE OR REPLACE VIEW vw_revenue_channel AS
SELECT
	st.channel,
    SUM(s.revenue_usd) AS revenue
FROM retail_reporting.vw_sales s
JOIN retail_reporting.vw_stores st ON s.store_key = st.store_key
GROUP BY st.channel;

-- Revenue by product category
CREATE OR REPLACE VIEW vw_revenue_category AS
SELECT
    p.category,
    SUM(s.revenue_usd) AS revenue
FROM retail_reporting.vw_sales s
JOIN retail_reporting.vw_products p ON s.product_key = p.product_key
GROUP BY p.category;

-- Top products by revenue
CREATE OR REPLACE VIEW vw_top_products AS
WITH products_revenue AS (
    SELECT
        p.product_name,
        SUM(s.revenue_usd) AS revenue
    FROM retail_reporting.vw_sales s
    JOIN retail_reporting.vw_products p ON s.product_key = p.product_key
    GROUP BY p.product_name
)
-- TOP 10
SELECT *,
	'TOP' AS rank_type
FROM (SELECT * FROM products_revenue ORDER BY revenue DESC LIMIT 10) top_10

UNION ALL

-- BOTTOM 10
SELECT *,
	'BOTTOM' AS rank_type
FROM (SELECT * FROM products_revenue ORDER BY revenue ASC LIMIT 10) bottom_10;

-- Revenue by geography
CREATE OR REPLACE VIEW vw_revenue_geography AS
SELECT
	st.country,
    COUNT(DISTINCT(st.store_key)) AS store_count,
    SUM(revenue_usd) AS total_revenue
FROM retail_reporting.vw_sales s
JOIN retail_reporting.vw_stores st ON s.store_key = st.store_key
GROUP BY st.country
ORDER BY total_revenue DESC;

-- Revenue concentration by customer
WITH order_revenue AS(
SELECT
	order_number,
	customer_key,
    SUM(revenue_usd) as revenue
FROM retail_reporting.vw_sales
GROUP BY order_number, customer_key
)
SELECT 
	customer_key,
    COUNT(customer_key) AS purchace_qty,
	SUM(revenue) AS revenue
FROM order_revenue
GROUP BY customer_key;

