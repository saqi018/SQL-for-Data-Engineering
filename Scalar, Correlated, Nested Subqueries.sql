


SELECT
Customer_Name,
Order_Amount
From Hub_Order
WHERE Order_Amount > ( SELECT AVG(Order_Amount) FROM Hub_Order) 




SELECT 
Rider_name,
Base_Salary
FROM Riders
WHERE Rider_id IN (SELECT Rider_id FROM Hub_Order WHERE Status = 'Delivered')



SELECT 
    o1.Order_id,
    o1.Customer_Name,
    o1.Status,
    o1.Order_Amount
FROM Hub_Order o1
WHERE o1.Order_Amount > (
    SELECT AVG(o2.Order_Amount)
    FROM Hub_Order o2
    WHERE o2.Status = o1.Status
);
