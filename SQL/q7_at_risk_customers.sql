
WITH at_risk AS (
    SELECT
        customerID,
        Contract,
        tenure,
        tenure_band,
        MonthlyCharges,
        TotalCharges,
        InternetService,
        TechSupport,
        OnlineSecurity,
        Churn
    FROM customers
    WHERE
        Contract = 'Month-to-month'
        AND tenure <= 12
        AND MonthlyCharges > 65
        AND TechSupport = 0
        AND OnlineSecurity = 0
)
SELECT
    *,
    RANK() OVER (ORDER BY MonthlyCharges DESC) AS priority_rank
FROM at_risk
ORDER BY priority_rank
LIMIT 25;
