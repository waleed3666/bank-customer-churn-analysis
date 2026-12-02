USE bank_churn;
SELECT Card_Type, COUNT(*) AS customers
FROM customers
GROUP BY Card_Type;