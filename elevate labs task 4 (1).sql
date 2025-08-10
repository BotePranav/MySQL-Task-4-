CREATE TABLE orders_data (
    order_id VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(20),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(150),
    sales NUMERIC(10,2),
    quantity INT,
    discount NUMERIC(4, 2),
    profit NUMERIC(10, 2)
);

select * from orders_data;

SET datestyle = 'MDY';

copy
orders_data (order_id, order_date, ship_date, ship_mode, customer_id, customer_name, segment, country, city, state, postal_code, region, product_id, category, sub_category, product_name, sales, quantity, discount, profit)
from 'C:\Program Files\PostgreSQL\16\stores_sales_forecasting.csv'
DELIMITER','
CSV HEADER;

SELECT *
FROM orders_data
WHERE Sales>1000;

SELECT customer_name, sales
FROM orders_data
ORDER BY sales ASC;

SELECT customer_name, sales
FROM orders_data
ORDER BY sales DESC;

SELECT country, count(*) as countrywithstates
FROM orders_data
GROUP BY country;

SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM orders_data;

SELECT 
    avg(Sales) AS avg_Sales,
    avg(Profit) AS avg_Profit
FROM orders_data;

SELECT "customer_id", "customer_name", Sales
FROM orders_data
WHERE Sales = (
    SELECT MAX(Sales)
    FROM orders_data
);

SELECT 
    "order_id",
    SUM(sales) AS Order_Sales,
    (SELECT SUM(Sales) FROM orders_data) AS Total_Sales
FROM orders_data
GROUP BY "order_id";

CREATE VIEW segment_sales_profit AS
SELECT 
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Sales) AS Avg_Sales,
    AVG(Profit) AS Avg_Profit
FROM orders_data
GROUP BY Segment;

SELECT * FROM segment_sales_profit;

CREATE VIEW daily_sales_summary AS
SELECT 
    "order_date",
    SUM(sales) AS Total_Sales,
    SUM(profit) AS Total_Profit,
    COUNT("order_id") AS Orders_Count
FROM orders_data
GROUP BY "order_date";

select * from daily_sales_summary;

CREATE INDEX idx_customer_id ON orders_data("customer_id");
CREATE INDEX idx_order_id ON orders_data("order_id");
CREATE INDEX idx_segment ON orders_data(Segment);
CREATE INDEX idx_region_state ON orders_data(region, state);
CREATE INDEX idx_order_date ON orders_data("order_date");

select * from orders_data;
