USE bank_churn;
SELECT Gender, COUNT(*) AS customers
FROM customers
GROUP BY Gender;