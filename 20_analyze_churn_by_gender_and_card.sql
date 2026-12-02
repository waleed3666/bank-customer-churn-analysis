USE bank_churn;

SELECT
    Gender,
    Card_Type,
    COUNT(*) AS total_customers,
    SUM(Exited) AS exited_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM customers
GROUP BY Gender, Card_Type
ORDER BY Gender, Card_Type;