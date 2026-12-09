SELECT
Rider_name,
Base_salary,
sum(base_salary) OVER() as total_company_salary,
(Base_salary * 100.0) / sum(base_salary) over()
FROM Riders

select
Customer_Name,
Order_Amount,
avg(order_amount) over() as Avg_Order_Amount,
Order_Amount - AVG(order_amount) over() as Diff_From_Avg
from
Hub_Order

