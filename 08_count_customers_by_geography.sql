USE bank_churn;
SELECT Geography, COUNT(*) AS customers
FROM customers
GROUP BY Geography;