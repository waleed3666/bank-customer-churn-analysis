USE bank_churn;
SELECT 
    COUNT(*) AS zero_balance_customers,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM customers), 2) AS pct
FROM customers
WHERE Balance = 0;