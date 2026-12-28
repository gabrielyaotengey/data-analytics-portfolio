# Marketing Analysis

## What this project is about

This was a Week 1 practice project. I was given messy marketing campaign data from October to December 2026.

The data had problems:

- Some campaign names and channels were written in different ways.
- Some dates were written in different formats.
- Some channels were missing.
- Some revenue values were missing.
- There were duplicate rows.

I cleaned 94 rows down to 90 rows.

## Questions I wanted to answer

1. How much money was spent in total, and how much revenue came back?
2. Which channel used money best?
3. Which channel was losing money?
4. Which campaign brought in the most revenue?
5. Did the results get better or worse from October to December?

## Tools and skills I used

- Excel
- Data cleaning
- IFERROR
- SUMIFS and COUNTIFS
- XLOOKUP
- ROAS, conversion rate and CPC calculations

## What I did

1. I cleaned the campaign names, channels, dates and money values.
2. I removed duplicate rows.
3. I marked missing channels as Unknown.
4. I treated missing revenue as 0.
5. I added columns for ROAS, conversion rate and CPC.
6. I summarised spend, revenue and conversions by channel, by campaign and by month.

## Key findings

- Total spend was $18,721.17.
- Total revenue was $30,533.21.
- Overall ROAS was 1.63. This means $1.63 came back for every $1 spent.
- Paid Search used money best, with a ROAS of 1.94.
- Paid Social spent the most money, at $5,567.20.
- The Unknown channel lost money, with a ROAS of 0.70. This is a problem because if we do not know where the money went, we cannot fix it.
- Email had the best conversion rate, at 5.45%.
- Retargeting Dec brought in the most revenue, at $6,988.48.
- ROAS by month was 1.16 in October, 1.92 in November and 1.76 in December. November was the best month. December spent more money but earned less for every dollar.

## What I learned

One thing I learned is that calculating numbers is not enough. You also need to understand what those numbers mean for the business.

I also learned two practical lessons:

1. Do not add up ROAS values from each row. That gives a wrong answer. You must calculate ROAS again from the total revenue and total spend.
2. Dates can go wrong quietly. Excel read some of my dates the wrong way because of the date format. My monthly numbers were wrong until I fixed the dates.

## Files

- `marketing_analysis.xlsx` — my final workbook, with the raw data, cleaned data, answers and README sheet.
