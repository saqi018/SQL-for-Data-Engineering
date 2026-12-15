--partition by using sum

SELECT
order_id,
Customer_Name,
status,
Sum(Order_Amount) OVER(Partition by Status) AS running_cash_total

FROM Hub_Order


--Parition by using sum 
SELECT
rider_name,
hub_id,
AVG(Base_salary) OVER(Partition By hub_id) AS Company_avg_salary -- asko run karne ka bad yeah null ayesha mailk agay jo ke hub id asing nahi hai 
FROM Riders 





