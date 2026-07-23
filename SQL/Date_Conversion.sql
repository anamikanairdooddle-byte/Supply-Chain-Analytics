USE supply_chain_analysis;

-- Add Temporary Date Columns

ALTER TABLE supply_chain
ADD COLUMN order_date_clean DATETIME;

ALTER TABLE supply_chain
ADD COLUMN shipping_date_clean DATETIME;

-- Convert Order Date

UPDATE supply_chain
SET order_date_clean =
CASE
    WHEN order_date LIKE '%/%'
        THEN STR_TO_DATE(order_date,'%c/%e/%Y %H:%i')

    WHEN order_date LIKE '%-%'
        THEN STR_TO_DATE(order_date,'%d-%m-%Y %H:%i:%s')

    ELSE NULL
END;

-- Validate Order Date Conversion

SELECT
    order_date,
    order_date_clean
FROM supply_chain
LIMIT 20;

SELECT
COUNT(*) AS Invalid_Order_Dates
FROM supply_chain
WHERE order_date_clean IS NULL;

SELECT
MIN(order_date_clean) AS Earliest_Order_Date,
MAX(order_date_clean) AS Latest_Order_Date
FROM supply_chain;

-- Convert Shipping Date

UPDATE supply_chain
SET shipping_date_clean =
CASE
    WHEN shipping_date LIKE '%/%'
        THEN STR_TO_DATE(shipping_date,'%c/%e/%Y %H:%i')

    WHEN shipping_date LIKE '%-%'
        THEN STR_TO_DATE(shipping_date,'%d-%m-%Y %H:%i:%s')

    ELSE NULL
END;

-- Validate Shipping Date Conversion

SELECT
    shipping_date,
    shipping_date_clean
FROM supply_chain
LIMIT 20;

SELECT
COUNT(*) AS Invalid_Shipping_Dates
FROM supply_chain
WHERE shipping_date_clean IS NULL;

SELECT
MIN(shipping_date_clean) AS Earliest_Shipping_Date,
MAX(shipping_date_clean) AS Latest_Shipping_Date
FROM supply_chain;

-- Replace Original Date Columns

ALTER TABLE supply_chain
DROP COLUMN order_date;

ALTER TABLE supply_chain
CHANGE COLUMN order_date_clean order_date DATETIME;

ALTER TABLE supply_chain
DROP COLUMN shipping_date;

ALTER TABLE supply_chain
CHANGE COLUMN shipping_date_clean shipping_date DATETIME;

-- Verify Final Table Structure

DESCRIBE supply_chain;

SHOW COLUMNS
FROM supply_chain;

SELECT
    order_date,
    shipping_date
FROM supply_chain
LIMIT 10;
