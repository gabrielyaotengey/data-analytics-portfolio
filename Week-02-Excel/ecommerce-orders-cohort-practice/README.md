# E-commerce Orders Cohort Practice — Weeks 1 and 2

## What the data was

Messy data in three separate tables: orders (123 rows), products (10 rows) and customers (35 rows), from October to December 2026.

## How the tables join

The orders table did not have product and customer information, so I used INDEX/MATCH to pull product name, category, unit cost and customer segment from the products and customers tables.

## What cohort means here

A cohort is a group of customers who first bought in the same month. In this file, cohort means the month of a customer's first completed order. I grouped customers into October, November and December cohorts, then checked how many of them bought again in the following months. 2 customers never completed an order, so they are not in any cohort.

## Assumptions

Revenue and profit count Completed orders only. If an order is not completed, it made no revenue and no gross profit. I removed 3 duplicate orders, leaving 120 orders.

## Headline finding

VIP customers brought $3,049.65, the most revenue of any segment. Total net revenue was $7,193.45 and gross profit was $3,790.45. Half of the October customers came back in November and December, so retention was steady but not strong.

## What I would check next

Why revenue dropped in November and December.

## File

- `ecommerce_orders_products_customers_cohort_analysis.xlsx` — orders, products, customers, pivot tables, cohort table and README sheets.
