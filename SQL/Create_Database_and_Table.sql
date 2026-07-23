/*
=====================================================================
Project Name : Supply Chain Analytics

Author       : Anamika

Tool         : MySQL (DBeaver)

Description  :
Creates the database and the Supply Chain table to store
transactional, customer, product, shipping, and logistics data.

=====================================================================
*/

-- Create Database

CREATE DATABASE IF NOT EXISTS supply_chain_analysis;

USE supply_chain_analysis;

-- Create Main Table

CREATE TABLE supply_chain (

    type VARCHAR(50),

    days_for_shipping_real INT,

    days_for_shipment_scheduled INT,

    benefit_per_order DECIMAL(10,2),

    sales_per_customer DECIMAL(10,2),

    delivery_status VARCHAR(50),

    late_delivery_risk TINYINT,

    category_id INT,

    category_name VARCHAR(100),

    customer_city VARCHAR(100),

    customer_country VARCHAR(100),

    customer_email VARCHAR(150),

    customer_fname VARCHAR(100),

    customer_id INT,

    customer_lname VARCHAR(100),

    customer_password VARCHAR(100),

    customer_segment VARCHAR(50),

    customer_state VARCHAR(100),

    customer_street VARCHAR(255),

    customer_zipcode VARCHAR(30),

    department_id INT,

    department_name VARCHAR(100),

    latitude DECIMAL(10,6),

    longitude DECIMAL(10,6),

    market VARCHAR(100),

    order_city VARCHAR(100),

    order_country VARCHAR(100),

    order_customer_id INT,

    order_date VARCHAR(50),

    order_id INT PRIMARY KEY,

    order_item_cardprod_id INT,

    order_item_discount DECIMAL(10,2),

    order_item_discount_rate DECIMAL(10,4),

    order_item_id INT,

    order_item_product_price DECIMAL(10,2),

    order_item_profit_ratio DECIMAL(10,4),

    order_item_quantity INT,

    sales DECIMAL(10,2),

    order_item_total DECIMAL(10,2),

    order_profit_per_order DECIMAL(10,2),

    order_region VARCHAR(100),

    order_state VARCHAR(100),

    order_status VARCHAR(50),

    product_card_id INT,

    product_category_id INT,

    product_image TEXT,

    product_name VARCHAR(255),

    product_price DECIMAL(10,2),

    shipping_date VARCHAR(50),

    shipping_mode VARCHAR(50)

);

-- Verify Table Structure

DESCRIBE supply_chain;