

USE supply_chain_analysis;

-- Create or replace the summary view

CREATE OR REPLACE VIEW vw_supply_chain_summary AS

SELECT

    -- Order Details
    order_id,
    order_date,
    shipping_date,
    order_status,

    -- Customer Details
    customer_id,
    customer_fname,
    customer_lname,
    customer_segment,
    customer_city,
    customer_state,
    customer_country,

    -- Product Details
    product_card_id,
    product_category_id,
    category_name,
    product_name,
    product_price,

    -- Sales Metrics
    sales,
    sales_per_customer,
    order_item_quantity,
    order_item_product_price,
    order_item_discount,
    order_item_discount_rate,
    order_item_total,
    benefit_per_order,
    order_profit_per_order,
    order_item_profit_ratio,

    -- Shipping Details
    shipping_mode,
    delivery_status,
    late_delivery_risk,
    days_for_shipping_real,
    days_for_shipment_scheduled,

    -- Geography
    market,
    order_region,
    order_country,
    order_state,

    -- Department
    department_id,
    department_name

FROM supply_chain;

-- Verify the View

SELECT *
FROM vw_supply_chain_summary
LIMIT 10;


-- Check total records

SELECT
COUNT(*) AS Total_Records
FROM vw_supply_chain_summary;


-- Check total sales

SELECT
ROUND(SUM(sales),2) AS Total_Sales
FROM vw_supply_chain_summary;


-- Check total profit

SELECT
ROUND(SUM(order_profit_per_order),2) AS Total_Profit
FROM vw_supply_chain_summary;


-- Verify columns

DESCRIBE vw_supply_chain_summary;


-- Sample data

SELECT

order_id,
customer_id,
product_name,
sales,
order_profit_per_order,
shipping_mode,
market

FROM vw_supply_chain_summary
LIMIT 20;