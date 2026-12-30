What the project is and the business questions.
1. Ecommerce data with three separate tables (databases) {orders, customers, and products}.
2. We want to know:
    a. how many order were completed, returned or cancelled.
    b. net revenue by product category, customer segment, and the products making the highest revenue.

Tables (DATABASES) used:
 orders table: contains information on orders placed whether completed, returned or cancelled.
 customers table: contains information on customers who placed an order whether completed, returned or cancelled.
 products table: have all information on products available for sale.
1. orders table lacks customer segment and customer acquisition_channel so I join the orders and customer tables using the customer_id columns from each table.
2. orders table do not have product name and product category so I used the product_id which is available in both tables to join them.

Assumptions: revenue counts Completed orders only; net revenue = quantity × unit_price × (1 − discount_pct/100); dates are yyyy-mm-dd; currency is USD

Key findings
1. 110 Completed orders out of 140 orders placed
2. Returning customer segment made you the most money with 49 orders and $3,668.45.
3. Fashion leads the net revenue by category with $2,217.60.


What I would check next
1. Why 17 orders were returned
2. Why 13 orders were cancelled?
I will try to understand the problem there (was it the business's fault or not) and how to solve it so we can reduce cancelled and returned orders.

Tools and skills used
1. SQL { INNER JOIN, LEFT JOIN, GROUP BY, HAVING, WHERE, aggregates}