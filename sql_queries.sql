/* ============================================================
   Advanced Retail Sales & Customer Analysis
   Tool: Google BigQuery
   ============================================================ */


/* ------------------------------------------------------------
   1. Monthly Sales Trend
   Business Question:
   How do total sales change over time?
   ------------------------------------------------------------ */

SELECT
  DATE_TRUNC(order_date, MONTH) AS sales_month,
  SUM(sales_amount) AS total_sales
FROM `retail_sql_project.retail_sales_clean`
GROUP BY sales_month
ORDER BY sales_month;


/* ------------------------------------------------------------
   2. Month-over-Month (MoM) Sales Growth
   Business Question:
   Are sales increasing or declining compared to the previous month?
   ------------------------------------------------------------ */

WITH monthly_sales AS (
  SELECT
    DATE_TRUNC(order_date, MONTH) AS sales_month,
    SUM(sales_amount) AS total_sales
  FROM `retail_sql_project.retail_sales_clean`
  GROUP BY sales_month
)

SELECT
  sales_month,
  total_sales,
  LAG(total_sales) OVER (ORDER BY sales_month) AS prev_month_sales,
  ROUND(
    (total_sales - LAG(total_sales) OVER (ORDER BY sales_month))
    / LAG(total_sales) OVER (ORDER BY sales_month) * 100,
    2
  ) AS mom_growth_pct
FROM monthly_sales
ORDER BY sales_month;


/* ------------------------------------------------------------
   3. Customer Cohort Retention Analysis
   Business Question:
   Do customers return after their first purchase?
   ------------------------------------------------------------ */

WITH first_purchase AS (
  SELECT
    customer_id,
    DATE_TRUNC(MIN(order_date), MONTH) AS cohort_month
  FROM `retail_sql_project.retail_sales_clean`
  GROUP BY customer_id
),

cohort_activity AS (
  SELECT
    r.customer_id,
    f.cohort_month,
    DATE_TRUNC(r.order_date, MONTH) AS activity_month,
    DATE_DIFF(
      DATE_TRUNC(r.order_date, MONTH),
      f.cohort_month,
      MONTH
    ) AS month_number
  FROM `retail_sql_project.retail_sales_clean` r
  JOIN first_purchase f
    ON r.customer_id = f.customer_id
)

SELECT
  cohort_month,
  month_number,
  COUNT(DISTINCT customer_id) AS active_customers
FROM cohort_activity
GROUP BY cohort_month, month_number
ORDER BY cohort_month, month_number;


/* ------------------------------------------------------------
   4. Promotion Effectiveness Analysis
   Business Question:
   Do promotions increase revenue and order value?
   ------------------------------------------------------------ */

SELECT
  CASE 
    WHEN sales_amount < 20 THEN 'Promoted'
    ELSE 'Not Promoted'
  END AS promotion_flag,
  COUNT(DISTINCT order_id) AS total_orders,
  SUM(sales_amount) AS total_sales,
  AVG(sales_amount) AS avg_order_value
FROM `retail_sql_project.retail_sales_clean`
GROUP BY promotion_flag;


/* ------------------------------------------------------------
   5. Top Customers by Lifetime Value
   Business Question:
   Which customers contribute the most revenue?
   ------------------------------------------------------------ */

SELECT
  customer_id,
  SUM(sales_amount) AS lifetime_value
FROM `retail_sql_project.retail_sales_clean`
GROUP BY customer_id
ORDER BY lifetime_value DESC
LIMIT 10;


/* ------------------------------------------------------------
   6. Top Products by Total Sales
   Business Question:
   Which products generate the highest revenue?
   ------------------------------------------------------------ */

SELECT
  product_id,
  product_name,
  SUM(sales_amount) AS total_sales
FROM `retail_sql_project.retail_sales_clean`
GROUP BY product_id, product_name
ORDER BY total_sales DESC
LIMIT 5;
