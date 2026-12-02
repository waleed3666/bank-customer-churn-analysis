USE bank_churn;

SELECT
    'Overall' AS analysis,
    'All customers' AS segment,
    COUNT(*) AS total_customers,
    SUM(Exited) AS exited_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct
FROM customers

UNION ALL

SELECT
    'Geography',
    Geography,
    COUNT(*),
    SUM(Exited),
    ROUND(AVG(Exited) * 100, 2)
FROM customers
GROUP BY Geography

UNION ALL

SELECT
    'Activity',
    CASE
        WHEN IsActiveMember = 1 THEN 'Active'
        ELSE 'Inactive'
    END,
    COUNT(*),
    SUM(Exited),
    ROUND(AVG(Exited) * 100, 2)
FROM customers
GROUP BY IsActiveMember

UNION ALL

SELECT
    'Products',
    CAST(NumOfProducts AS CHAR),
    COUNT(*),
    SUM(Exited),
    ROUND(AVG(Exited) * 100, 2)
FROM customers
GROUP BY NumOfProducts;