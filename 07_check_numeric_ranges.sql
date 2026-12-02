USE bank_churn;
SELECT 
    MIN(CreditScore) AS min_credit, MAX(CreditScore) AS max_credit,
    MIN(Age) AS min_age, MAX(Age) AS max_age,
    MIN(Tenure) AS min_tenure, MAX(Tenure) AS max_tenure,
    MIN(Balance) AS min_balance, MAX(Balance) AS max_balance,
    MIN(NumOfProducts) AS min_products, MAX(NumOfProducts) AS max_products,
    MIN(EstimatedSalary) AS min_salary, MAX(EstimatedSalary) AS max_salary,
    MIN(Satisfaction_Score) AS min_satisfaction, MAX(Satisfaction_Score) AS max_satisfaction,
    MIN(Point_Earned) AS min_points, MAX(Point_Earned) AS max_points
FROM customers;