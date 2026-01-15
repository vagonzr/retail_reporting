-- ============================================
-- Data Quality Script
-- Project: Retail Reporting
-- Description: Check data quality in retail reporting database
-- ============================================

-- check for duplicates

---- Check for duplicates in sales table
SELECT 
    order_number,
    line_item,
    COUNT(*) AS cnt
FROM retail_reporting.sales
GROUP BY order_number, line_item
HAVING COUNT(*) > 1;
-- Result: 0 Rows

-- ============================================

-- Check for unexpected nulls
---- Sales without customer key
SELECT COUNT(*) AS missing_customer_key
FROM retail_reporting.sales
WHERE customer_key IS NULL;
-- Result: 0 Rows


---- Check for sales without product key
SELECT COUNT(*) AS missing_product_key
FROM retail_reporting.sales
WHERE product_key IS NULL;
-- Result: 0 Rows

-- ===========================================

-- Data validity

---- Check for delivery dates only for online sales
SELECT COUNT(*) AS missing_delivery_date
FROM retail_reporting.sales
WHERE store_key = 0 AND delivery_date IS NULL;
-- Result: 0 Rows

---- Check for products with null unit cost or price
SELECT COUNT(*) AS missing_unit_cost_or_price
FROM retail_reporting.products
WHERE unit_cost_usd IS NULL OR unit_price_usd IS NULL;
-- Result: 0 Rows

--- Check for products with price less than unit cost
SELECT *
FROM retail_reporting.products
WHERE unit_price_usd < unit_cost_usd;
-- Result: 0 Rows

---- Check for stores with product quantity less than or equal to zero
SELECT *
FROM retail_reporting.sales
WHERE quantity <= 0;
-- Result: 0 Rows

---- Check for sales with delivery date before order date
SELECT *
FROM retail_reporting.sales
WHERE delivery_date < order_date;
-- Result: 0 Rows

---- Check for customers with invalid age (less than 13 or greater than 100)
SELECT *
FROM retail_reporting.customers
WHERE TIMESTAMPDIFF(YEAR, birthday, CURRENT_DATE) NOT BETWEEN 13 AND 100;
-- Result: 0 Rows


-- ============================================
-- End of Script
-- ============================================