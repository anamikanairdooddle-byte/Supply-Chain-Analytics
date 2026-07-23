USE supply_chain_analysis;

-- Rank products based on total sales

SELECT

    product_name,

    ROUND(SUM(sales),2) AS Total_Sales,

    RANK() OVER(
        ORDER BY SUM(sales) DESC
    ) AS Sales_Rank

FROM vw_supply_chain_summary

GROUP BY product_name;

--------------------------------------------------------

-- Dense Rank products by profit

SELECT

    product_name,

    ROUND(SUM(order_profit_per_order),2) AS Total_Profit,

    DENSE_RANK() OVER(
        ORDER BY SUM(order_profit_per_order) DESC
    ) AS Profit_Rank

FROM vw_supply_chain_summary

GROUP BY product_name;

--------------------------------------------------------

-- Row Number for customer sales

SELECT

    customer_id,

    customer_fname,

    customer_lname,

    ROUND(SUM(sales),2) AS Total_Sales,

    ROW_NUMBER() OVER(
        ORDER BY SUM(sales) DESC
    ) AS Customer_Rank

FROM vw_supply_chain_summary

GROUP BY

customer_id,
customer_fname,
customer_lname;

--------------------------------------------------------

-- Running Total of Sales

SELECT

    order_date,

    sales,

    SUM(sales) OVER(
        ORDER BY order_date
    ) AS Running_Sales

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Running Profit

SELECT

    order_date,

    order_profit_per_order,

    SUM(order_profit_per_order) OVER(
        ORDER BY order_date
    ) AS Running_Profit

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Previous Order Sales

SELECT

    order_id,

    order_date,

    sales,

    LAG(sales) OVER(
        ORDER BY order_date
    ) AS Previous_Sale

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Next Order Sales

SELECT

    order_id,

    order_date,

    sales,

    LEAD(sales) OVER(
        ORDER BY order_date
    ) AS Next_Sale

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Compare Current Sale with Previous Sale

SELECT

    order_id,

    order_date,

    sales,

    LAG(sales) OVER(
        ORDER BY order_date
    ) AS Previous_Sale,

    sales -
    LAG(sales) OVER(
        ORDER BY order_date
    ) AS Difference

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Rank Customers within each Market

SELECT

    market,

    customer_id,

    ROUND(SUM(sales),2) AS Total_Sales,

    RANK() OVER(

        PARTITION BY market

        ORDER BY SUM(sales) DESC

    ) AS Market_Rank

FROM vw_supply_chain_summary

GROUP BY

market,
customer_id;

--------------------------------------------------------

-- Rank Products within each Category

SELECT

    category_name,

    product_name,

    ROUND(SUM(sales),2) AS Sales,

    DENSE_RANK() OVER(

        PARTITION BY category_name

        ORDER BY SUM(sales) DESC

    ) AS Category_Rank

FROM vw_supply_chain_summary

GROUP BY

category_name,
product_name;

--------------------------------------------------------

-- Average Sales by Market

SELECT

    market,

    sales,

    ROUND(

        AVG(sales) OVER(

            PARTITION BY market

        ),2

    ) AS Avg_Market_Sales

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Maximum Sales within each Market

SELECT

    market,

    sales,

    MAX(sales) OVER(

        PARTITION BY market

    ) AS Max_Market_Sale

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Minimum Sales within each Market

SELECT

    market,

    sales,

    MIN(sales) OVER(

        PARTITION BY market

    ) AS Min_Market_Sale

FROM vw_supply_chain_summary;

--------------------------------------------------------

-- Percentage Contribution of Each Market

SELECT

    market,

    ROUND(SUM(sales),2) AS Sales,

    ROUND(

        SUM(sales) * 100 /

        SUM(SUM(sales)) OVER(),

        2

    ) AS Market_Percentage

FROM vw_supply_chain_summary

GROUP BY market;

--------------------------------------------------------

-- Cumulative Sales by Year

SELECT

    YEAR(order_date) AS Order_Year,

    MONTH(order_date) AS Order_Month,

    ROUND(SUM(sales),2) AS Monthly_Sales,

    SUM(SUM(sales)) OVER(

        PARTITION BY YEAR(order_date)

        ORDER BY MONTH(order_date)

    ) AS Cumulative_Sales

FROM vw_supply_chain_summary

GROUP BY

YEAR(order_date),
MONTH(order_date)

ORDER BY

Order_Year,
Order_Month;