
USE supply_chain_analysis;

-- Total Sales

SELECT
ROUND(SUM(sales),2) AS Total_Sales
FROM vw_supply_chain_summary;

-- Total Profit

SELECT
ROUND(SUM(order_profit_per_order),2) AS Total_Profit
FROM vw_supply_chain_summary;

-- Total Orders

SELECT
COUNT(DISTINCT order_id) AS Total_Orders
FROM vw_supply_chain_summary;

-- Total Customers

SELECT
COUNT(DISTINCT customer_id) AS Total_Customers
FROM vw_supply_chain_summary;

-- Average Order Value

SELECT
ROUND(AVG(order_item_total),2) AS Average_Order_Value
FROM vw_supply_chain_summary;

-- Profit Margin

SELECT
ROUND(
(SUM(order_profit_per_order)/SUM(sales))*100,2
) AS Profit_Margin
FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Sales by Market

SELECT

market,

ROUND(SUM(sales),2) AS Total_Sales

FROM vw_supply_chain_summary

GROUP BY market

ORDER BY Total_Sales DESC;

--------------------------------------------------------

-- Sales by Region

SELECT

order_region,

ROUND(SUM(sales),2) AS Total_Sales

FROM vw_supply_chain_summary

GROUP BY order_region

ORDER BY Total_Sales DESC;

--------------------------------------------------------

-- Sales by Country

SELECT

order_country,

ROUND(SUM(sales),2) AS Total_Sales

FROM vw_supply_chain_summary

GROUP BY order_country

ORDER BY Total_Sales DESC;

--------------------------------------------------------

-- Top 10 Products

SELECT

product_name,

ROUND(SUM(sales),2) AS Total_Sales

FROM vw_supply_chain_summary

GROUP BY product_name

ORDER BY Total_Sales DESC

LIMIT 10;

--------------------------------------------------------

-- Bottom 10 Products

SELECT

product_name,

ROUND(SUM(sales),2) AS Total_Sales

FROM vw_supply_chain_summary

GROUP BY product_name

ORDER BY Total_Sales

LIMIT 10;

--------------------------------------------------------

-- Top Categories

SELECT

category_name,

ROUND(SUM(sales),2) AS Sales

FROM vw_supply_chain_summary

GROUP BY category_name

ORDER BY Sales DESC;

--------------------------------------------------------

-- Customer Segments

SELECT

customer_segment,

COUNT(*) AS Orders,

ROUND(SUM(sales),2) AS Sales

FROM vw_supply_chain_summary

GROUP BY customer_segment

ORDER BY Sales DESC;

--------------------------------------------------------

-- Top Customers

SELECT

customer_id,

customer_fname,

customer_lname,

ROUND(SUM(sales),2) AS Sales

FROM vw_supply_chain_summary

GROUP BY

customer_id,

customer_fname,

customer_lname

ORDER BY Sales DESC

LIMIT 10;

--------------------------------------------------------

-- Delivery Status

SELECT

delivery_status,

COUNT(*) AS Orders

FROM vw_supply_chain_summary

GROUP BY delivery_status;

--------------------------------------------------------

-- Shipping Mode Performance

SELECT

shipping_mode,

COUNT(*) AS Orders,

ROUND(SUM(sales),2) AS Sales,

ROUND(AVG(days_for_shipping_real),2) AS Avg_Delivery_Days

FROM vw_supply_chain_summary

GROUP BY shipping_mode;

--------------------------------------------------------

-- Late Delivery Percentage

SELECT

ROUND(

SUM(CASE WHEN late_delivery_risk=1 THEN 1 ELSE 0 END)

/

COUNT(*)*100

,2) AS Late_Delivery_Percentage

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Average Shipping Days

SELECT

ROUND(AVG(days_for_shipping_real),2) AS Average_Real_Shipping_Days,

ROUND(AVG(days_for_shipment_scheduled),2) AS Average_Scheduled_Days

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Average Product Price

SELECT

ROUND(AVG(product_price),2) AS Average_Product_Price

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Total Quantity Sold

SELECT

SUM(order_item_quantity) AS Total_Quantity

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Average Profit Ratio

SELECT

ROUND(AVG(order_item_profit_ratio),2) AS Average_Profit_Ratio

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Monthly Sales Trend

SELECT

YEAR(order_date) AS Year,

MONTH(order_date) AS Month,

ROUND(SUM(sales),2) AS Sales

FROM vw_supply_chain_summary

GROUP BY

YEAR(order_date),

MONTH(order_date)

ORDER BY

Year,

Month;

--------------------------------------------------------

-- Monthly Profit Trend

SELECT

YEAR(order_date) AS Year,

MONTH(order_date) AS Month,

ROUND(SUM(order_profit_per_order),2) AS Profit

FROM vw_supply_chain_summary

GROUP BY

YEAR(order_date),

MONTH(order_date)

ORDER BY

Year,

Month;

--------------------------------------------------------

-- Orders by Year

SELECT

YEAR(order_date) AS Order_Year,

COUNT(order_id) AS Orders

FROM vw_supply_chain_summary

GROUP BY YEAR(order_date)

ORDER BY Order_Year;

--------------------------------------------------------

-- Top States by Sales

SELECT

order_state,

ROUND(SUM(sales),2) AS Sales

FROM vw_supply_chain_summary

GROUP BY order_state

ORDER BY Sales DESC

LIMIT 10;

--------------------------------------------------------

-- Highest Profit Countries

SELECT

order_country,

ROUND(SUM(order_profit_per_order),2) AS Profit

FROM vw_supply_chain_summary

GROUP BY order_country

ORDER BY Profit DESC;

--------------------------------------------------------

-- Market-wise Profit

SELECT

market,

ROUND(SUM(order_profit_per_order),2) AS Profit

FROM vw_supply_chain_summary

GROUP BY market

ORDER BY Profit DESC;

--------------------------------------------------------

-- Best Selling Categories

SELECT

category_name,

SUM(order_item_quantity) AS Quantity_Sold

FROM vw_supply_chain_summary

GROUP BY category_name

ORDER BY Quantity_Sold DESC;

--------------------------------------------------------

-- Top 10 Highest Value Orders

SELECT

order_id,

customer_id,

ROUND(order_item_total,2) AS Order_Value

FROM vw_supply_chain_summary

ORDER BY Order_Value DESC

LIMIT 10;