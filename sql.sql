CREATE TABLE superstore (
    row_id INTEGER,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(30),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC(12,4),
    quantity INTEGER,
    discount NUMERIC(5,2),
    profit NUMERIC(12,4)
);
select count(*)
from superstore;

select * from superstore
limit 10;

SELECT
    COUNT(DISTINCT "Order ID") AS total_orders,
    COUNT(DISTINCT "Customer ID") AS total_customers
FROM superstore;

SELECT
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit,
    AVG("Sales") AS average_order_line_value
FROM superstore;

SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        "Order ID",
        SUM("Sales") AS order_total
    FROM superstore
    GROUP BY "Order ID"
) AS orders;

SELECT
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore;


SELECT
    "Category",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Category"
ORDER BY total_sales DESC;


SELECT
    "Region",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Region"
ORDER BY total_sales DESC;
SELECT
    "Product Name",
    SUM("Sales") AS total_sales
FROM superstore
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;


SELECT
    "Customer ID",
    "Customer Name",
    SUM("Sales") AS total_revenue
FROM superstore
GROUP BY "Customer ID", "Customer Name"
ORDER BY total_revenue DESC
LIMIT 10;



SELECT
    "Sub-Category",
    SUM("Sales") AS total_sales,
    SUM("Profit") AS total_profit
FROM superstore
GROUP BY "Sub-Category"
HAVING SUM("Profit") < 0
ORDER BY total_profit ASC;


SELECT
    DATE_TRUNC('month', "Order Date"::DATE) AS sales_month,
    SUM("Sales") AS total_sales
FROM superstore
GROUP BY sales_month
ORDER BY sales_month;


SELECT
    "Order ID",
    "Product Name",
    "Discount",
    "Sales",
    "Profit"
FROM superstore
WHERE "Discount" >= 0.5
  AND "Profit" <= 0
ORDER BY "Discount" DESC;
