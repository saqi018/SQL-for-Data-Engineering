USE SwiftMart_DB;
GO

SELECT 
    Rider_id,
    Rider_name,
    Rating,
 
    COALESCE(Rating, 0.0) AS Clean_Rating,

    CASE 
        WHEN Rating >= 4.5 THEN 'Star Rider'
        WHEN Rating >= 3.5 THEN 'Good'
        WHEN Rating IS NULL THEN 'Not Rated Yet'
        ELSE 'Needs Improvement'
    END AS Performance_Status,

    ROUND(Base_salary / NULLIF(Hub_id, 1), 2) AS Safe_Bonus_Calc
FROM Riders;