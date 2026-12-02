USE bank_churn;

SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(Exited) AS exited_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;