# Advanced Retail Sales & Customer Analysis (SQL – BigQuery)

## Project Overview
This project focuses on using advanced SQL techniques to analyze retail sales data and customer behavior. The objective is to answer real-world business questions related to sales performance, customer retention, promotion effectiveness, and revenue concentration using SQL only.

The entire analysis was performed in **Google BigQuery**, without using any visualization tools, emphasizing strong SQL skills and business reasoning.

---

## Dataset
- Over **500,000 retail transaction records**
- Includes customer purchases, product details, order dates, quantities, prices, and regions
- Dataset represents online retail transactions over multiple months

---

## Key Business Questions Addressed
- How do sales trend over time?
- Are sales growing month-over-month?
- Do customers return after their first purchase?
- Are promotions actually increasing revenue?
- Which customers and products drive the most revenue?

---

## Key Analyses Performed

### 1. Sales Trend Analysis
- Analyzed monthly sales trends to identify seasonality
- Identified peak sales periods during year-end months

### 2. Month-over-Month Growth Analysis
- Calculated MoM growth percentages using window functions
- Observed high volatility and strong seasonal spikes

### 3. Customer Cohort Retention Analysis
- Grouped customers by first purchase month
- Tracked repeat purchases over subsequent months
- Identified high early churn after the first purchase

### 4. Customer Segmentation (RFM – Conceptual)
- Applied Recency, Frequency, and Monetary (RFM) analysis concepts
- Segmented customers into high-, medium-, and low-value groups
- Identified a small group of high-value customers driving a large share of revenue

### 5. Promotion Effectiveness Analysis
- Compared promoted vs non-promoted orders
- Found that promotions generate similar order volume but significantly lower revenue per order

### 6. Top Customers & Products
- Identified top customers by lifetime value
- Found strong revenue concentration among a small customer segment
- Identified best-selling products contributing disproportionately to total sales

---

## Tools & Skills Used
- **SQL (Google BigQuery)**
- Common Table Expressions (CTEs)
- Window functions
- Aggregations and ranking
- Date-based analysis
- Business insight generation

---

## Key Takeaways
- Sales exhibit strong seasonality with peak performance during year-end months
- Customer retention drops significantly after the first purchase
- Promotions drive short-term volume but not high-value transactions
- Revenue is highly concentrated among a small group of customers and products

---

## Project Structure


## Conclusion
This project demonstrates the ability to use SQL to perform end-to-end business analysis, transform raw data into insights, and communicate findings clearly for decision-making purposes.

