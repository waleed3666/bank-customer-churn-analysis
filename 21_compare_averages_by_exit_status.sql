USE bank_churn;

SELECT
    Exited,
    COUNT(*) AS total_customers,
    ROUND(AVG(Age), 2) AS avg_age,
    ROUND(AVG(Balance), 2) AS avg_balance,
    ROUND(AVG(EstimatedSalary), 2) AS avg_salary
FROM customers
GROUP BY Exited
ORDER BY Exited;