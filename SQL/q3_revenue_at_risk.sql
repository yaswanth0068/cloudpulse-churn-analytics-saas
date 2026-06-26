
WITH revenue_summary AS (
    SELECT
        Contract,
        tenure_band,
        SUM(MonthlyCharges) AS total_mrr,
        SUM(CASE WHEN Churn = 1 THEN MonthlyCharges ELSE 0 END) AS mrr_at_risk,
        COUNT(*) AS total_customers,
        SUM(Churn) AS churned_customers
    FROM customers
    GROUP BY Contract, tenure_band
)
SELECT
    Contract,
    tenure_band,
    total_customers,
    churned_customers,
    ROUND(total_mrr, 2) AS total_mrr,
    ROUND(mrr_at_risk, 2) AS mrr_at_risk,
    ROUND(mrr_at_risk * 100.0 / total_mrr, 2) AS pct_mrr_at_risk
FROM revenue_summary
ORDER BY mrr_at_risk DESC
LIMIT 10;
