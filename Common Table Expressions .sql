WITH Delivered_list AS(
SELECT Customer_Name, Status
from Hub_Order
WHERE Status = 'Delivered'

)

SELECT * from Delivered_list