SELECT
Rider_name,
Base_salary,
sum(base_salary) OVER() as total_company_salary,
(Base_salary * 100.0) / sum(base_salary) over()
FROM Riders



