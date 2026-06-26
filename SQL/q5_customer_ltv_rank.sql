
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn,
    RANK() OVER (ORDER BY TotalCharges DESC) AS ltv_rank,
    NTILE(4) OVER (ORDER BY TotalCharges DESC) AS ltv_quartile
FROM customers
ORDER BY TotalCharges DESC
LIMIT 20;
