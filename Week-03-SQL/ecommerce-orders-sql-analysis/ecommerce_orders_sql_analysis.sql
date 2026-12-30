-- Q1. Headline numbers. How many completed orders were there, AND what was total net revenue?

SELECT  COUNT(order_id)                                        AS completed_orders
       ,SUM(quantity*unit_price * (1 - discount_pct / 100.00)) AS total_net_revenue
FROM orders
WHERE status = 'Completed'
;

-- Q2. Revenue by category. Which category brought the most net revenue FROM completed orders? Show every category, highest first.
 
SELECT  category
       ,ROUND(SUM(quantity*unit_price * (1 - discount_pct / 100.00)),2) AS net_revenue_per_category
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id
WHERE status = 'Completed'
GROUP BY  category
ORDER BY  net_revenue_per_category DESC
;

-- Q3. Revenue by segment. Show completed orders AND net revenue for each customer segment, highest revenue first.

SELECT segment,
        ROUND(SUM(quantity*unit_price * (1 - discount_pct / 100.00)), 2) AS net_revenue_per_segment,
        COUNT(*) AS completed_orders
FROM orders
INNER JOIN customers   
ON orders.customer_id = customers.customer_id
WHERE status = 'Completed'
GROUP BY segment
ORDER BY net_revenue_per_segment DESC
;

-- Q4. Top 5 products. Show the top 5 products by net revenue FROM completed orders.

SELECT product_name,
        ROUND(SUM(quantity*unit_price * (1 - discount_pct / 100.00)), 2) AS net_revenue_per_product
FROM orders
INNER JOIN products
ON orders.product_id = products.product_id
WHERE status = 'Completed'
GROUP BY product_name
ORDER BY net_revenue_per_product DESC
LIMIT 5
;    

-- Q5. Monthly revenue. Show completed orders AND net revenue for each month (2026-10, 2026-11, 2026-12).



SELECT
    strftime('%Y-%m', order_date) AS month,
    COUNT(order_id) AS completed_orders,
    SUM(quantity * unit_price * (1 - discount_pct / 100.0)) AS net_revenue
FROM orders
WHERE status = 'Completed'
AND order_date >= '2026-10-01'
AND order_date < '2027-01-01'
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month;



-- Q6. Customers who never completed an order. How many customers have no completed order? Use LEFT JOIN.

SELECT COUNT(customers.customer_id) AS customers_with_no_completed_order
FROM customers
LEFT JOIN orders
ON orders.customer_id = customers.customer_id
AND orders.status = 'Completed'
WHERE orders.customer_id IS NULL
;


-- Q7. Repeat customers. Which customers completed 4 or more orders? Show customer_id AND completed order count, highest first. Use GROUP BY  AND HAVING.

SELECT customer_id,
    COUNT(*) AS number_of_order
FROM orders
WHERE status = 'Completed'
GROUP BY customer_id
HAVING number_of_order >= 4
ORDER BY number_of_order DESC
;

-- Q8. Order status. How many orders are IN each status?

SELECT status,
        COUNT(*) AS order_status
FROM orders
GROUP BY status
ORDER BY order_status DESC
;