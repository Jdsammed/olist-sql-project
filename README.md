# Olist E-Commerce SQL Analysis

A SQL project analyzing the Brazilian E-Commerce dataset by Olist — 100,000+ real orders (2016–2018) across customers, sellers, products, payments, and reviews.

## About the Dataset
This dataset comes from [Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), a real Brazilian e-commerce marketplace. It contains anonymized data on orders, customers, products, sellers, payments, and reviews.

## Tools Used
- PostgreSQL 18
- pgAdmin
- VS Code (SQLTools extension)

## Database Schema
9 tables: customers, orders, order_items, order_payments, order_reviews, products, sellers, geolocation, product_category_name_translation

## Key Questions Answered
- Total orders and unique customers
- Order status distribution
- Total revenue generated
- Top-selling product categories (English translated)
- Revenue per product category
- Top sellers by revenue
- Customer distribution by city/state
- Average review score per category
- Most common payment types
- Month-over-month order trends
- Average delivery time
- Percentage of late deliveries
- Highest revenue month
- Average time between order approval and shipping
- Product category revenue ranking (window functions)
- First and last order date per customer
- Cumulative (running total) revenue over time
- Top 3 best-selling products within each category
- Repeat customer identification (CTEs)
- One-time vs repeat buyer segmentation and average order value
- Correlation between delivery delay and review score
- Freight cost to price ratio by state

## Skills Demonstrated
- Relational schema design (primary keys, foreign keys)
- Data cleaning and import (handling malformed CSV data)
- Joins (INNER JOIN across multiple tables)
- Aggregations (COUNT, SUM, AVG)
- Date/time functions (DATE_TRUNC, EXTRACT)
- Window functions (RANK, ROW_NUMBER, PARTITION BY, running totals)
- Common Table Expressions (CTEs)
- Business-oriented data analysis (RFM-style segmentation, correlation analysis)

## Dataset Source
[Kaggle: Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Author
Sammed Duradundi ([GitHub](https://github.com/Jdsammed))