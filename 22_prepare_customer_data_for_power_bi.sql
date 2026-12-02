USE bank_churn;

SELECT
    CustomerId,
    Geography,
    Gender,
    Age,
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age < 40 THEN '30-39'
        WHEN Age < 50 THEN '40-49'
        WHEN Age < 60 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    Tenure,
    NumOfProducts,
    IsActiveMember,
    Complain,
    Balance,
    EstimatedSalary,
    Exited
FROM customers;