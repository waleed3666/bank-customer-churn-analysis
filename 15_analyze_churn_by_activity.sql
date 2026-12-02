USE bank_churn;

SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,
    SUM(Exited) AS exited_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM customers
GROUP BY IsActiveMember
ORDER BY IsActiveMember;