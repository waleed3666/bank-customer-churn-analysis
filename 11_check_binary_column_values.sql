USE bank_churn;
SELECT 
    SUM(HasCrCard NOT IN (0,1)) AS bad_card,
    SUM(IsActiveMember NOT IN (0,1)) AS bad_active,
    SUM(Exited NOT IN (0,1)) AS bad_exited,
    SUM(Complain NOT IN (0,1)) AS bad_complain
FROM customers;