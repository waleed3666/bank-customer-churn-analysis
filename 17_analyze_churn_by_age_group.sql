USE bank_churn;

SELECT
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age < 40 THEN '30-39'
        WHEN Age < 50 THEN '40-49'
        WHEN Age < 60 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(Exited) AS exited_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;