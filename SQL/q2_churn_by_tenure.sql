
SELECT
    tenure_band,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned,
    ROUND(SUM(Churn) * 100.0 / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM customers
GROUP BY tenure_band
ORDER BY
    CASE tenure_band
        WHEN '0-1 Year'   THEN 1
        WHEN '1-2 Years'  THEN 2
        WHEN '2-4 Years'  THEN 3
        WHEN '4+ Years'   THEN 4
    END;
