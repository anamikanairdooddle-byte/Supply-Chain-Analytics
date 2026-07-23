USE supply_chain_analysis;

-- SECTION 1 : Verify Dataset

-- Total Records

SELECT COUNT(*) AS Total_Records
FROM supply_chain;

-- Total Columns

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA='supply_chain_analysis'
AND TABLE_NAME='supply_chain';

-- Preview Dataset

SELECT *
FROM supply_chain
LIMIT 10;

-- SECTION 2 : Check NULL Values

SELECT
SUM(type IS NULL) AS Type_Null,
SUM(category_name IS NULL) AS Category_Null,
SUM(customer_city IS NULL) AS CustomerCity_Null,
SUM(customer_country IS NULL) AS CustomerCountry_Null,
SUM(customer_state IS NULL) AS CustomerState_Null,
SUM(order_country IS NULL) AS OrderCountry_Null,
SUM(order_region IS NULL) AS Region_Null,
SUM(product_name IS NULL) AS ProductName_Null,
SUM(product_price IS NULL) AS ProductPrice_Null,
SUM(order_date IS NULL) AS OrderDate_Null,
SUM(shipping_date IS NULL) AS ShippingDate_Null
FROM supply_chain;

-- SECTION 3 : Check Duplicate Orders

SELECT
order_id,
COUNT(*) AS Duplicate_Count
FROM supply_chain
GROUP BY order_id
HAVING COUNT(*) > 1;

-- SECTION 4 : Check Unique Values

SELECT DISTINCT market
FROM supply_chain;

SELECT DISTINCT shipping_mode
FROM supply_chain;

SELECT DISTINCT delivery_status
FROM supply_chain;

SELECT DISTINCT customer_segment
FROM supply_chain;

SELECT DISTINCT order_status
FROM supply_chain;

-- SECTION 5 : Verify Numeric Columns

SELECT

MIN(sales) AS Min_Sales,
MAX(sales) AS Max_Sales,

MIN(product_price) AS Min_ProductPrice,
MAX(product_price) AS Max_ProductPrice,

MIN(order_item_quantity) AS Min_Qty,
MAX(order_item_quantity) AS Max_Qty

FROM supply_chain;

-- SECTION 6 : Final Data Validation

DESCRIBE supply_chain;

SHOW COLUMNS FROM supply_chain;

SELECT COUNT(*) AS Total_Rows
FROM supply_chain;

SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'supply_chain_analysis'
AND TABLE_NAME = 'supply_chain';