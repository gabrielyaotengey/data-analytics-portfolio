# E-commerce Analysis — Week 1

## What the data was

115 e-commerce orders from September to November 2026. The data was messy: duplicate rows, mixed date formats, dollar signs in prices, inconsistent capitalisation, and blank channels and discounts.

## What I did

I kept the raw data untouched and cleaned a copy. I removed 5 duplicates, leaving 110 orders. I standardised product, category, status, channel and country names. Blank channel became "Unknown". Blank discount became 0. I added gross revenue, net revenue and a true/false column for completed orders.

## Assumptions

Revenue counts Completed orders only. Returned and cancelled orders earn nothing.

## Headline finding

Total completed net revenue was $3,232.60 from 62 orders. Footwear was the top category at $817.65. But Fashion had the worst return and cancellation rate at 57.9%, so the business should check Fashion quality and sizing before pushing more Fashion sales.

## What I would check next

Why average order value fell every month, from $62.58 in September to $43.32 in November.

## File

- `ecommerce_analysis.xlsx` — raw data, cleaned data, answers with takeaways, README and diagnostic sheets.
