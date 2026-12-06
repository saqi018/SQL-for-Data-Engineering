/* Hub_Order table se wo orders (Customer_Name, Order_Amount) 
dikhao jin ki Order_Amount averageorder amount se zyada hai.

(Hint: Bilkul upar wali #1 query ki copy hai, bas table 
Hub_Order aur column Order_Amount rakhna hai). 


SELECT
Customer_Name,
Order_Amount
From Hub_Order
WHERE Order_Amount > ( SELECT AVG(Order_Amount) FROM Hub_Order) 


Un riders ka Rider_name aur Base_salary (Riders table se)
dikhao jinhon ne kam az kam ek 'Delivered'
order (Hub_Order table se) complete kiya hai. 
(Hint: Bahar Riders table rakho, aur WHERE Rider_id IN
(...) ke andar Hub_Order se SELECT Rider_id FROM Hub_Order
WHERE Status = 'Delivered' likho).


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
*/