USE supply_chain_analysis;

-- Top 10 Products by Sales

WITH ProductSales AS (

    SELECT

        product_name,

        ROUND(SUM(sales),2) AS Total_Sales

    FROM vw_supply_chain_summary

    GROUP BY product_name

)

SELECT *

FROM ProductSales

ORDER BY Total_Sales DESC

LIMIT 10;

-- Top 10 Customers by Sales

WITH CustomerSales AS (

    SELECT

        customer_id,

        customer_fname,

        customer_lname,

        ROUND(SUM(sales),2) AS Total_Sales

    FROM vw_supply_chain_summary

    GROUP BY

        customer_id,
        customer_fname,
        customer_lname

)

SELECT *

FROM CustomerSales

ORDER BY Total_Sales DESC

LIMIT 10;

-- Sales by Market

WITH MarketSales AS (

    SELECT

        market,

        ROUND(SUM(sales),2) AS Total_Sales

    FROM vw_supply_chain_summary

    GROUP BY market

)

SELECT *

FROM MarketSales

ORDER BY Total_Sales DESC;


-- Profit by Region

WITH RegionProfit AS (

    SELECT

        order_region,

        ROUND(SUM(order_profit_per_order),2) AS Total_Profit

    FROM vw_supply_chain_summary

    GROUP BY order_region

)

SELECT *

FROM RegionProfit

ORDER BY Total_Profit DESC;

-- Category Performance

WITH CategorySales AS (

    SELECT

        category_name,

        ROUND(SUM(sales),2) AS Total_Sales,

        SUM(order_item_quantity) AS Quantity_Sold

    FROM vw_supply_chain_summary

    GROUP BY category_name

)

SELECT *

FROM CategorySales

ORDER BY Total_Sales DESC;

-- Customers with Above Average Sales

WITH CustomerSales AS (

    SELECT

        customer_id,

        ROUND(SUM(sales),2) AS Total_Sales

    FROM vw_supply_chain_summary

    GROUP BY customer_id

)

SELECT *

FROM CustomerSales

WHERE Total_Sales >

(

    SELECT AVG(Total_Sales)

    FROM CustomerSales

);

-- Products with Above Average Profit

WITH ProductProfit AS (

    SELECT

        product_name,

        ROUND(SUM(order_profit_per_order),2) AS Total_Profit

    FROM vw_supply_chain_summary

    GROUP BY product_name

)

SELECT *

FROM ProductProfit

WHERE Total_Profit >

(

    SELECT AVG(Total_Profit)

    FROM ProductProfit

)

ORDER BY Total_Profit DESC;

-- Shipping Performance

WITH ShippingPerformance AS (

    SELECT

        shipping_mode,

        ROUND(AVG(days_for_shipping_real),2) AS Avg_Shipping_Days,

        ROUND(SUM(sales),2) AS Sales

    FROM vw_supply_chain_summary

    GROUP BY shipping_mode

)

SELECT *

FROM ShippingPerformance

ORDER BY Sales DESC;

-- Monthly Sales

WITH MonthlySales AS (

    SELECT

        YEAR(order_date) AS Order_Year,

        MONTH(order_date) AS Order_Month,

        ROUND(SUM(sales),2) AS Monthly_Sales

    FROM vw_supply_chain_summary

    GROUP BY

        YEAR(order_date),
        MONTH(order_date)

)

SELECT *

FROM MonthlySales

ORDER BY

Order_Year,
Order_Month;

-- Country Performance

WITH CountrySales AS (

    SELECT

        order_country,

        ROUND(SUM(sales),2) AS Total_Sales,

        ROUND(SUM(order_profit_per_order),2) AS Total_Profit

    FROM vw_supply_chain_summary

    GROUP BY order_country

)

SELECT *

FROM CountrySales

ORDER BY Total_Sales DESC;

-- Best Selling Category in Each Market

WITH CategoryMarketSales AS (

    SELECT

        market,

        category_name,

        SUM(sales) AS Total_Sales,

        RANK() OVER(

            PARTITION BY market

            ORDER BY SUM(sales) DESC

        ) AS Sales_Rank

    FROM vw_supply_chain_summary

    GROUP BY

        market,
        category_name

)

SELECT

market,
category_name,
Total_Sales

FROM CategoryMarketSales

WHERE Sales_Rank = 1;

-- Late Delivery Analysis

WITH DeliveryStats AS (

    SELECT

        delivery_status,

        COUNT(*) AS Orders,

        ROUND(AVG(days_for_shipping_real),2) AS Avg_Days

    FROM vw_supply_chain_summary

    GROUP BY delivery_status

)

SELECT *

FROM DeliveryStats;

-- Top 5 States by Profit

WITH StateProfit AS (

    SELECT

        order_state,

        ROUND(SUM(order_profit_per_order),2) AS Total_Profit

    FROM vw_supply_chain_summary

    GROUP BY order_state

)

SELECT *

FROM StateProfit

ORDER BY Total_Profit DESC

LIMIT 5;