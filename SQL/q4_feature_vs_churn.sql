
SELECT
    'TechSupport'      AS feature, ROUND(AVG(CASE WHEN TechSupport     = 1 THEN Churn END) * 100, 2) AS churn_with,    ROUND(AVG(CASE WHEN TechSupport     = 0 THEN Churn END) * 100, 2) AS churn_without
FROM customers
UNION ALL
SELECT 'OnlineSecurity',  ROUND(AVG(CASE WHEN OnlineSecurity  = 1 THEN Churn END) * 100, 2), ROUND(AVG(CASE WHEN OnlineSecurity  = 0 THEN Churn END) * 100, 2) FROM customers
UNION ALL
SELECT 'OnlineBackup',    ROUND(AVG(CASE WHEN OnlineBackup    = 1 THEN Churn END) * 100, 2), ROUND(AVG(CASE WHEN OnlineBackup    = 0 THEN Churn END) * 100, 2) FROM customers
UNION ALL
SELECT 'DeviceProtection',ROUND(AVG(CASE WHEN DeviceProtection= 1 THEN Churn END) * 100, 2), ROUND(AVG(CASE WHEN DeviceProtection= 0 THEN Churn END) * 100, 2) FROM customers
UNION ALL
SELECT 'StreamingTV',     ROUND(AVG(CASE WHEN StreamingTV     = 1 THEN Churn END) * 100, 2), ROUND(AVG(CASE WHEN StreamingTV     = 0 THEN Churn END) * 100, 2) FROM customers;
