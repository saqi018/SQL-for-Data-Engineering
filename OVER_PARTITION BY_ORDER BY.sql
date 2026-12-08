SELECT
order_id,
Customer_Name,
status,
Sum(Order_Amount) OVER(Partition by Status)

FROM Hub_Order

