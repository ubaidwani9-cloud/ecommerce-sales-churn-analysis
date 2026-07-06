select * from [dbo].[Churn_data]

-- 1. TOTAL REVENUE & ORDERS BY REGION
SELECT Region,
       COUNT(*) AS total_orders,
       SUM(OrderValue) AS total_revenue,
       ROUND(AVG(OrderValue),2) AS avg_order_value
FROM [dbo].[Churn_data]
GROUP BY Region
ORDER BY total_revenue DESC


-- 2. REVENUE BY PRODUCT CATEGORY (with % share)
SELECT ProductCategory,
       SUM(OrderValue) AS revenue,
       ROUND(100.0 * SUM(OrderValue) / SUM(SUM(OrderValue)) OVER (), 1) AS pct_of_total
FROM [dbo].[Churn_data]
GROUP BY ProductCategory
ORDER BY revenue DESC


-- 3. MONTH-OVER-MONTH REVENUE TREND
SELECT 
    FORMAT(OrderDate, 'yyyy-MM') AS [month],
    SUM(OrderValue) AS monthly_revenue,
    LAG(SUM(OrderValue)) OVER (ORDER BY FORMAT(OrderDate, 'yyyy-MM')) AS prev_month_revenue,
    ROUND(
        100.0 * (SUM(OrderValue) - LAG(SUM(OrderValue)) OVER (ORDER BY FORMAT(OrderDate, 'yyyy-MM')))
        / NULLIF(LAG(SUM(OrderValue)) OVER (ORDER BY FORMAT(OrderDate, 'yyyy-MM')), 0), 
        1
    ) AS mom_growth_pct
FROM [dbo].[Churn_data]
GROUP BY FORMAT(OrderDate, 'yyyy-MM')
ORDER BY [month]


--- 4. CUSTOMER-LEVEL ROLLUP (one row per customer — needed for churn analysis)
CREATE VIEW customer_summary AS 
SELECT CustomerID,
       MIN(Region)    AS Region,
       MIN(CustomerTenureMonths) AS TenureMonths,
       MIN(PaymentMethod) AS PreferredPayment,
       MIN(Churned) AS Churned,
       COUNT(*)  AS order_count,
       SUM(OrderValue) AS total_spend
FROM [dbo].[Churn_data]
GROUP BY CustomerID
 

 -- 5. CHURN RATE BY REGION
SELECT Region,
       COUNT(*) AS customers,
       SUM(CASE WHEN Churned='Yes' THEN 1 ELSE 0 END) AS churned_customers,
       ROUND(100.0 * SUM(CASE WHEN Churned='Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM customer_summary
GROUP BY Region
ORDER BY churn_rate_pct DESC;


-- 6. CHURN RATE BY TENURE BUCKET (identifies "danger zone" for new customers)
SELECT 
    CASE
        WHEN TenureMonths <= 6  THEN '0-6 months'
        WHEN TenureMonths <= 12 THEN '6-12 months'
        WHEN TenureMonths <= 24 THEN '12-24 months'
        ELSE '24+ months' -- Changed to '24+ months' so it accurately catches > 36
    END AS tenure_bucket,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN Churned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_rate_pct
FROM customer_summary
GROUP BY 
    CASE
        WHEN TenureMonths <= 6  THEN '0-6 months'
        WHEN TenureMonths <= 12 THEN '6-12 months'
        WHEN TenureMonths <= 24 THEN '12-24 months'
        ELSE '24+ months'
    END
ORDER BY MIN(TenureMonths);


-- 7. REVENUE AT RISK — total historical spend from customers who have churned
SELECT SUM(CASE WHEN Churned='Yes' THEN total_spend ELSE 0 END) AS revenue_from_churned_customers,
       SUM(total_spend) AS total_revenue,
       ROUND(100.0 * SUM(CASE WHEN Churned='Yes' THEN total_spend ELSE 0 END) / SUM(total_spend), 1) AS pct_at_risk
FROM customer_summary


-- 8. TOP 20 HIGH-VALUE ACTIVE CUSTOMERS (retention priority list)
SELECT top 20 CustomerID, Region, order_count, total_spend
FROM customer_summary
WHERE Churned = 'No'
ORDER BY total_spend DESC



-- 9. RFM-STYLE SEGMENT: Frequency vs Monetary quartiles (simplified RFM without recency)
SELECT CustomerID, Region, order_count, total_spend,
       NTILE(4) OVER (ORDER BY order_count) AS frequency_quartile,
       NTILE(4) OVER (ORDER BY total_spend) AS monetary_quartile
FROM customer_summary;
 