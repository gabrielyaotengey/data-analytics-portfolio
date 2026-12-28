# Customer Analysis — Week 2

## What the data was

140 orders, 12 products and 40 customers from October to December 2026.

## How the tables join

Orders join to products on product_id and to customers on customer_id. I used INDEX/MATCH to bring product name, category, unit cost and customer segment into the orders sheet. A cohort is the month of a customer's first completed order.

## Assumptions

Revenue and profit count Completed orders only. 4 of the 40 customers never completed an order, so they are in no cohort.

## Headline finding

Net revenue was $7,442.95 and gross profit was $3,369.95. December revenue was $2,522.05, and 68.3% of it came from customers who first bought in October. Growth here is repeat customers, not new ones. Only 5 new customers arrived in December, so the business should protect its October customers and also check why new customer numbers dropped.

## Cohort retention

66.7% of October customers still bought in December, so retention is strong. But the cohorts are small and only 3 months long, so I treat these rates as directional, not proof.

## What I would check next

Why 4 customers never completed an order, and whether Fashion revenue is driven by discounts.

## File

- `customer_analysis.xlsx` — orders, customers, products, cohorts, dashboard, pivot tables and README sheets.
