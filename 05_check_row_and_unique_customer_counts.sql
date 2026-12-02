USE bank_churn;
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerId) AS unique_customers
FROM customers;