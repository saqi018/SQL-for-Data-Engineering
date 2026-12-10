WITH Ranked_order as
( SELECT
Customer_Name,
Order_Amount,
Status,
DENSE_RANK() over(partition by status  order by order_amount desc) as Amount_Rank
from
Hub_Order)

select *
from Ranked_order
where Amount_Rank = 1;