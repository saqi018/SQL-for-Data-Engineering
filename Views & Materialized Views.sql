-- Simple Viwe 

CREATE VIEW vw_Delivered AS
SELECT Order_id, Customer_Name, Order_Amount
FROM Hub_Order
WHERE Status = 'Delivered';

select * from vw_Delivered

-- MATERIALIZED VIEW
CREATE MATERIALIZED VIEW mv_Delivered AS
SELECT Order_id, Customer_Name, Order_Amount
FROM Hub_Order
WHERE Status = 'Delivered';

SELECT *  FROM mv_Delivered
