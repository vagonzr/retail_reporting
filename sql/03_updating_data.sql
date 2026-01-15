-- ============================================
-- Data Update Script
-- Project: Retail Reporting
-- Description: Update sales data using a staging table
-- ============================================

-- Create stage table for updating sales data

CREATE TABLE if NOT EXISTS stg_sales (
    order_number INT,
    line_item INT,
    order_date_raw VARCHAR(20),
    delivery_date_raw VARCHAR(20),
    customer_key INT,
    store_key INT,
    product_key INT,
    quantity INT,
    currency_code VARCHAR(10)
);

-- TRUNCATE TABLE stg_sales;

-- Load new sales data into staging table

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sales.csv'
INTO TABLE stg_sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

INSERT INTO sales (order_number, line_item, order_date, delivery_date, customer_key, store_key, product_key, quantity, currency_code)
SELECT
    s.order_number,
    s.line_item,
    STR_TO_DATE(TRIM(s.order_date_raw), '%m/%d/%Y') AS order_date,
    CASE 
        WHEN TRIM(s.delivery_date_raw) = '' THEN NULL
        ELSE STR_TO_DATE(TRIM(s.delivery_date_raw), '%m/%d/%Y')
    END AS delivery_date,
    s.customer_key,
    s.store_key,
    s.product_key,
    s.quantity,
    s.currency_code
FROM stg_sales s
Left JOIN sales a
    ON s.order_number = a.order_number AND s.line_item = a.line_item
    WHERE a.order_number IS NULL;

-- ============================================
-- End of Script
-- ============================================