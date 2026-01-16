-- ============================================
-- Data Load Script Local environment only
-- Project: Retail Reporting
-- Description: Bulk load CSV files into MySQL

-- CSVs must be placed in MySQL secure_file_priv directory
-- ============================================

-- Disable foreign key checks to avoid constraint issues during load
SET FOREIGN_KEY_CHECKS = 0;

-- Truncate tables before loading new data
TRUNCATE TABLE sales;
TRUNCATE TABLE stores;
TRUNCATE TABLE products;
TRUNCATE TABLE customers;

-- Load Customers data
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customers_extended.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    customer_key,
    gender,
    name,
    city,
    state_code,
    state,
    zip_code,
    country,
    continent,
    @birthday
)
SET birthday = STR_TO_DATE(TRIM(@birthday), '%m/%d/%Y');

-- Load Products data
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    product_key,
    product_name,
    brand,
    color,
    @unit_cost,
    @unit_price,
    subcategory_key,
    subcategory,
    category_key,
    category
)
SET
    unit_cost_usd  = CAST(
        REPLACE(REPLACE(TRIM(@unit_cost), '$', ''), ',', '')
        AS DECIMAL(10,2)
    ),
    unit_price_usd = CAST(
        REPLACE(REPLACE(TRIM(@unit_price), '$', ''), ',', '')
        AS DECIMAL(10,2)
    );

-- Load Stores data
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Stores.csv'
INTO TABLE stores
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
store_key,
country,
state,
@square_meters,
@open_date
)
SET 
    square_meters =
        CASE
            WHEN TRIM(@square_meters) = '' THEN NULL
            ELSE CAST(@square_meters AS UNSIGNED)
        END,
    open_date = STR_TO_DATE(TRIM(@open_date), '%m/%d/%Y');

-- Load Sales data
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sales_synthetic.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    order_number,
    line_item,
    @order_date,
    @delivery_date,
    customer_key,
    store_key,
    product_key,
    quantity,
    currency_code
)
SET 
    order_date =
    CASE
        -- MM/DD/YYYY
        WHEN @order_date LIKE '%/%' THEN
            STR_TO_DATE(@order_date, '%m/%d/%Y')

        -- YYYY-MM-DD
        ELSE
            DATE(@order_date)
    END,
    delivery_date = 
        CASE 
            WHEN TRIM(@delivery_date) = '' THEN NULL
            ELSE STR_TO_DATE(TRIM(@delivery_date), '%m/%d/%Y')
        END;

-- Load Exchange Rates data
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Exchange_Rates_Synthetic.csv'
INTO TABLE exchange_rates
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    @date_raw,
    currency,
    exchange_rate
)
SET date =
    CASE
        -- MM/DD/YYYY
        WHEN @date_raw LIKE '%/%' THEN
            STR_TO_DATE(@date_raw, '%m/%d/%Y')

        -- YYYY-MM-DD
        ELSE
            DATE(@date_raw)
    END;

-- Re-enable foreign key checks after load
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- End of Script
-- ============================================