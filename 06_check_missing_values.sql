USE bank_churn;
SELECT 
    SUM(RowNumber IS NULL) AS null_rownumber,
    SUM(CustomerId IS NULL) AS null_customerid,
    SUM(Surname IS NULL) AS null_surname,
    SUM(CreditScore IS NULL) AS null_credit,
    SUM(Geography IS NULL) AS null_geo,
    SUM(Gender IS NULL) AS null_gender,
    SUM(Age IS NULL) AS null_age,
    SUM(Tenure IS NULL) AS null_tenure,
    SUM(Balance IS NULL) AS null_balance,
    SUM(NumOfProducts IS NULL) AS null_products,
    SUM(HasCrCard IS NULL) AS null_card_flag,
    SUM(IsActiveMember IS NULL) AS null_active,
    SUM(EstimatedSalary IS NULL) AS null_salary,
    SUM(Exited IS NULL) AS null_exited,
    SUM(Complain IS NULL) AS null_complain,
    SUM(Satisfaction_Score IS NULL) AS null_satisfaction,
    SUM(Card_Type IS NULL) AS null_card_type,
    SUM(Point_Earned IS NULL) AS null_points
FROM customers;