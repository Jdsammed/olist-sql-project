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


-- 6 What is the total revenue per product category

SELECT t.product_category_name_english, count(price) as total_revenue
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
JOIN product_category_name_translation t ON p.product_category_name=t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- 7 Which sellers have generated the most revenue

SELECT oi.seller_id, SUM(oi.price) AS total_revenue
FROM order_items oi
GROUP BY oi.seller_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 8 Which cities/states have the most customers

SELECT customer_state, COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC
LIMIT 10;


-- 9 What is the average review score per product category

SELECT t.product_category_name_english, ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM order_reviews r
JOIN order_items oi ON r.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY avg_review_score DESC
LIMIT 10;


-- 10 Which payment type is most commonly used by customers

SELECT payment_type, COUNT(*) AS total_payments
FROM order_payments
GROUP BY payment_type
ORDER BY total_payments DESC;


-- 16 Rank product categories by revenue

SELECT
    t.product_category_name_english,
    SUM(oi.price) AS total_revenue,
    RANK() OVER (ORDER BY SUM(oi.price) DESC) AS revenue_rank
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY revenue_rank;


-- 17 First and most recent order date per customer
SELECT DISTINCT
    customer_id,
    MIN(order_purchase_timestamp) OVER (PARTITION BY customer_id) AS first_order_date,
    MAX(order_purchase_timestamp) OVER (PARTITION BY customer_id) AS last_order_date
FROM orders;


-- 19 Top 3 best-selling products within each category
SELECT *
FROM (
    SELECT
        t.product_category_name_english,
        oi.product_id,
        COUNT(*) AS total_sold,
        ROW_NUMBER() OVER (PARTITION BY t.product_category_name_english ORDER BY COUNT(*) DESC) AS rank_in_category
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN product_category_name_translation t ON p.product_category_name = t.product_category_name
    GROUP BY t.product_category_name_english, oi.product_id
) ranked
WHERE rank_in_category <= 3
ORDER BY product_category_name_english, rank_in_category;


-- 20 Identify repeat customers (more than 1 order) using a CTE
WITH customer_order_counts AS (
    SELECT customer_id, COUNT(*) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_order_counts
WHERE total_orders > 1
ORDER BY total_orders DESC;


-- 21 Segment customers into "one-time" vs "repeat" buyers and compare average order value
WITH customer_orders AS (
    SELECT o.customer_id, COUNT(DISTINCT o.order_id) AS order_count, SUM(op.payment_value) AS total_spent
    FROM orders o
    JOIN order_payments op ON o.order_id = op.order_id
    GROUP BY o.customer_id
),
segmented AS (
    SELECT
        customer_id,
        total_spent,
        order_count,
        CASE WHEN order_count > 1 THEN 'Repeat Buyer' ELSE 'One-Time Buyer' END AS customer_segment
    FROM customer_orders
)
SELECT customer_segment, COUNT(*) AS num_customers, ROUND(AVG(total_spent), 2) AS avg_order_value
FROM segmented
GROUP BY customer_segment;


-- 22 Correlation between delivery delay and review score
WITH delivery_delay AS (
    SELECT
        o.order_id,
        EXTRACT(EPOCH FROM (o.order_delivered_customer_date - o.order_estimated_delivery_date)) / 86400 AS delay_days,
        r.review_score
    FROM orders o
    JOIN order_reviews r ON o.order_id = r.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
)
SELECT
    ROUND(CORR(delay_days, review_score)::numeric, 3) AS delay_review_correlation
FROM delivery_delay;


-- 23  Which state has the highest average freight cost relative to product price?
SELECT
    c.customer_state,
    ROUND(AVG(oi.freight_value), 2) AS avg_freight,
    ROUND(AVG(oi.price), 2) AS avg_price,
    ROUND(AVG(oi.freight_value) / NULLIF(AVG(oi.price), 0), 3) AS freight_to_price_ratio
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY freight_to_price_ratio DESC
LIMIT 10;