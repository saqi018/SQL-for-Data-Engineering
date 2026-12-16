SELECT
order_id,
Order_Amount,
Rider_id
INTO #Big_Order
From Hub_Order
WHERE Order_Amount > 3000

SELECT * 
from #Big_Order

-- CTAS

SELECT
Rider_id,
Rider_name,
Hub_id,
Base_salary
INTO Hub1_Rider
FROM Riders
WHERE Hub_id = 1


SELECT * 
From Hub1_Rider
