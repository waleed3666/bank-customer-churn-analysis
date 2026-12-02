USE bank_churn;
SELECT 
    COUNT(*) AS total_customers,
    SUM(Exited) AS churned,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(Balance), 2) AS avg_balance,
    ROUND(AVG(EstimatedSalary), 2) AS avg_salary,
    ROUND(AVG(CreditScore), 0) AS avg_credit_score,
    ROUND(AVG(Satisfaction_Score), 2) AS avg_satisfaction
FROM customers;