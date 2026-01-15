-- ============================================
-- Data Transformation Script
-- Project: Retail Reporting
-- Description: Create new views with new columns for the analysis
-- ============================================

-- Stores table
CREATE OR REPLACE VIEW vw_stores AS
    SELECT store_key, country, state, open_date,
        CASE 
            WHEN store_key=0 THEN 'online'
            ELSE 'physical'
        END AS channel
    FROM retail_reporting.stores;

-- Customers table
CREATE OR REPLACE VIEW vw_customers AS
WITH birthday_cal AS(
    SELECT customer_key, gender, name, city, state_code, state, zip_code, country, continent, birthday,
    YEAR(CURDATE())-YEAR(birthday) AS age
FROM retail_reporting.customers
)
SELECT *,
    CASE
        WHEN age < 18 THEN 'underage'
        WHEN age <= 25 THEN '18-25'
        WHEN age <= 35 THEN '26-35'
        WHEN age <= 45 THEN '36-45'
        WHEN age <= 55 THEN '46-55'
        ELSE '55+'
    END AS age_range
FROM birthday_cal;

-- Products table
CREATE OR REPLACE VIEW vw_products AS
SELECT product_key, product_name, brand, color, unit_cost_usd, unit_price_usd, subcategory_key, subcategory, category_key, category,
    (unit_price_usd-unit_cost_usd)/unit_price_usd AS unit_margin
FROM retail_reporting.products;

-- Sales table
CREATE OR REPLACE VIEW vw_sales AS
WITH sales_cal AS(
    SELECT s.order_number, s.line_item, s.quantity, s.order_date, s.delivery_date, s.customer_key, s.store_key, s.product_key,
    s.quantity*p.unit_cost_usd AS cost_usd,
    s.quantity*p.unit_price_usd AS revenue_usd
FROM retail_reporting.sales s
LEFT JOIN retail_reporting.products p
    ON s.product_key=p.product_key
)
SELECT *,
    revenue_usd-cost_usd AS profit_usd
FROM sales_cal;