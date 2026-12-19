# Dubai Real Estate Market Analysis 2026

End-to-end analysis of 145,361 Dubai real estate sales (Jan-Nov 2026) from Dubai Land Department open data, using Python, MySQL and Power BI.

## Data Source
- Dubai Land Department (DLD) transactions, open data on Dubai Pulse: https://www.dubaipulse.gov.ae
- Period covered: 1 January 2026 to 30 November 2026
- Rows used: 145,361 sales transactions after cleaning, in 249 areas
- The large raw file is not uploaded. Only the cleaned file is in this repo.

## Tools
Python (Pandas, Matplotlib, Seaborn), MySQL, Power BI

## What I Did
1. **Cleaning (Python):** checked missing values and duplicates, fixed data types, kept sales transactions only, created price per sqm, and standardised area names (for example "BUSINESS BAY" and "Business Bay" became one area).
2. **Analysis and charts (Python):** 8 charts covering price per sqm, top areas, monthly transactions, property types, outliers and correlation.
3. **SQL (MySQL):** 5 queries using GROUP BY, AVG, ORDER BY with LIMIT, and RANK() with PARTITION BY.
4. **Dashboard (Power BI):** 4 KPI cards, 3 charts (top 10 areas, monthly trend, property type split) and slicers.

## Dashboard
![Dashboard](dashboard.png)

## Key Findings
1. Total sales value is **444.46 billion AED** across 145,361 transactions in 249 areas.
2. **Business Bay** leads by total value, with about 24.6 billion AED.
3. **January** is the strongest month (about 72.2 billion AED) and August is the weakest (about 27.8 billion AED).
4. **Units** are 84% of the transactions but 54% of the value. **Land** is only 8% of the transactions but 36% of the value.
5. The median price is about **18,394 AED per sqm**, below the average of about 20,596, because a few very large outlier deals pull the average up.

## Recommendations
1. Check the area before the property type: Business Bay, Madinat Al Mataar and Al Yelayiss 1 have the highest total value, so they have the deepest activity (Finding 2).
2. Compare prices using the median, not the average, because outliers make the average look higher than a typical deal (Finding 5).
3. Expect more activity early in the year, and plan purchases or listings around the stronger months (Finding 3). This is based on one year of data (2026), so confirm it with more years.

## Files in this Repo
- `dubai_clean_sales_v2.csv`: cleaned dataset (145,361 rows)
- `Dubai_Real_Estate_Market_Analysis.ipynb`: cleaning and analysis notebook
- `Queries.sql`: the 5 MySQL queries
- `Dubai_Real_Estate_Dashboard.pbix`: Power BI dashboard file
- `dashboard.png`: dashboard screenshot
- 8 chart images (`.png`): boxplot, correlation heatmap, median price by property type, monthly transactions, price per sqm histogram, top 10 areas, top 10 median price, transactions by group
