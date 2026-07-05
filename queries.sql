--1 total orders in the data set

SELECT count(*) AS  total_orders
FROM orders;

--2 number of unique customers have placed orders

SELECT count(DISTINCT customer_id) as unique_customers
FROM orders;
    

--3  different order statuses, and orders fall into each

SELECT order_status ,count(*)as total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders desc;

--4  total revenue generated

SELECT sum(payment_value) AS total_revenue
from order_payments;

--5 top 10 product categories by number of orders (english names)

SELECT t.product_category_name_english ,count(*) as total_orders
from order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN product_category_name_translation t on p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY total_orders DESC
LIMIT 10;
