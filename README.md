# Global Superstore Sales & Profitability Analysis (2011–2014)
**Course:** ITT117 – Data Science | **Student:** Najee Wright | **Lecturer:** Stefan Watson

## Executive Summary
An end-to-end data analytics investigation of 51,290 Global Superstore retail transactions (2011–2014) across Excel, SQL, and Tableau. Analysis reveals that while **Technology** generates the highest net profit and overall revenue grows steadily year-over-year, aggressive discounting above **20% (`Medium` and `High` discount tiers)** systematically drives negative profit margins across global markets.

## Interactive Dashboard
* **Live Tableau Public Dashboard:** [View Interactive Dashboard](https://public.tableau.com/views/GlobalSuperstorePerformanceOverview_17972992534140/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

![Global Superstore Performance Overview](dashboard/dashboard_overview.png)

## Repository Structure
* `/report` – Full analytical writeup, methodology, and strategic recommendations
* `/sql` – Structured SQL queries answering core business performance questions
* `/excel` – Cleaned Superstore dataset, feature-engineered `Discount.Tier`, and pivot summaries
* `/dashboard` – Packaged Tableau workbook (`.twbx`) and high-resolution dashboard export

## Key Analytical Findings
1. **Category Profitability:** Technology leads overall profitability, whereas Furniture suffers from thin margins due to heavy promotional discounting.
2. **Multi-Year Growth:** Both Sales and Profit demonstrate consistent upward momentum from 2011 through 2014.
3. **Discount Threshold Impact:** Orders with `No Discount` and `Low (1%–20%)` discounts remain consistently profitable, while `Medium (21%–50%)` and `High (>50%)` tiers erode net profit.
