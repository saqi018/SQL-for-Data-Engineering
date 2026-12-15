SELECT 
Rider_id,
Rider_name,
Base_salary,
LAG(base_salary) Over(Order By rider_id) AS Pr_rider_salary,
base_salary - LAG(base_salary) OVER(order By rider_id) as diff_salary
from Riders


SELECT 
    Order_id,
    Customer_Name,
    Order_Amount,
    LAG(Order_Amount)         OVER(ORDER BY Order_id) AS Previous_Order,
    LEAD(Order_Amount)        OVER(ORDER BY Order_id) AS Next_Order,
    FIRST_VALUE(Order_Amount) OVER(ORDER BY Order_id) AS First_Order,
    Order_Amount - LAG(Order_Amount) OVER(ORDER BY Order_id) AS Diff_From_Previous
FROM Hub_Order;