CREATE PROCEDURE sp_get_riders_by_Hub
  @Hub_id Varchar(50)
  AS
  BEGIN

  SELECT 
Rider_id,
Rider_name,
Base_salary,
Hub_id
FROM Riders
WHERE Hub_id = @Hub_id;
END;

EXEC sp_get_riders_by_Hub 3