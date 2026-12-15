-- ============================================================================
-- PROJECT: SwiftMart Logistics Data Pipeline & Quality Audits (Phases 1 - 5)
-- AUTHOR:  Saqib Khan
-- ENGINE:  Microsoft SQL Server (SSMS)
-- ============================================================================


-- ============================================================================
-- PHASE 1: Database Setup & Schema Structure (DDL & Constraints)
-- ============================================================================
CREATE DATABASE SwiftMart_DB;
GO

USE SwiftMart_DB;
GO

CREATE TABLE Hub (
    Hub_id INT PRIMARY KEY,
    Hub_Name VARCHAR(50) NOT NULL UNIQUE,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE Riders (
    Rider_id INT PRIMARY KEY,
    Rider_name VARCHAR(50) NOT NULL,
    Phone VARCHAR(20),
    Hub_id INT FOREIGN KEY REFERENCES Hub(Hub_id),
    Base_salary DECIMAL(10,2) NOT NULL
);

-- Schema Evolution: Adding Rating column
ALTER TABLE Riders 
ADD Rating DECIMAL(3,2);

CREATE TABLE Hub_Order (
    Order_id INT PRIMARY KEY,
    Customer_Name VARCHAR(50) NOT NULL,
    Order_Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20),
    Rider_id INT FOREIGN KEY REFERENCES Riders(Rider_id)
);
GO


-- ============================================================================
-- PHASE 2: Data Ingestion, Updates & Hygiene (DML)
-- ============================================================================

-- 1. Insert Hubs (Hub 4 intentionally left empty for Anti-Join audit)
INSERT INTO Hub (Hub_id, Hub_Name, City) VALUES 
(1, 'TCS', 'ISLAMABAD'),
(2, 'Leopards', 'LAHORE'), 
(3, 'Daraz', 'PESHAWAR'),
(4, 'PakPost', 'KARACHI');

-- 2. Insert Riders (Includes 1 unassigned rider & 1 duplicate entry for audits)
INSERT INTO Riders (Rider_id, Rider_name, Phone, Hub_id, Base_salary, Rating) VALUES
(101, 'Ali Raza', '0300-1112233', 1, 45000.00, NULL),
(102, 'Sara Khan', '0321-4445566', 1, 60000.00, NULL),
(103, 'Bilal Ahmed', '0333-7778899', 1, 38000.00, NULL),
(104, 'Saad Tariq', '0312-9990011', 2, 52000.00, NULL),
(105, 'Usman Ghani', '0345-2223344', 3, 70000.00, NULL),
(106, 'Ayesha Malik', '0301-5556677', NULL, 35000.00, NULL),
(107, 'Sara Khan', '0321-4445566', 2, 60000.00, NULL);

-- 3. Insert Orders (Includes unassigned order & low-value cancelled order)
INSERT INTO Hub_Order (Order_id, Customer_Name, Order_Amount, Status, Rider_id) VALUES
(1001, 'Zainab Fatima', 2500.00, 'Delivered', 101), 
(1002, 'Kamran Akmal', 1800.00, 'Delivered', 102),
(1003, 'Hina Pervaiz', 350.00, 'Cancelled', 103),
(1004, 'Omer Farooq', 4200.00, 'Pending', 101),
(1005, 'Sana Javed', 1200.00, 'Delivered', 104), 
(1006, 'Tariq Mahmood', 950.00, 'Cancelled', 102),
(1007, 'Nida Yasir', 3100.00, 'Pending', NULL),
(1008, 'Fawad Alam', 1500.00, 'Delivered', 105);

-- 4. Update Performance Ratings
UPDATE Riders SET Rating = 4.3 WHERE Rider_id = 101;
UPDATE Riders SET Rating = 3.9 WHERE Rider_id = 102;
UPDATE Riders SET Rating = 2.5 WHERE Rider_id = 103;
UPDATE Riders SET Rating = 4.8 WHERE Rider_id = 104;
UPDATE Riders SET Rating = 2.7 WHERE Rider_id = 105;
UPDATE Riders SET Rating = 4.0 WHERE Rider_id = 106;

-- 5. Apply 10% Salary Increment for Top Performers (Rating > 4.5)
UPDATE Riders 
SET Base_salary = Base_salary * 1.10 
WHERE Rating > 4.5;

-- 6. Data Hygiene: Remove low-value cancelled orders (< 500)
DELETE FROM Hub_Order 
WHERE Status = 'Cancelled' 
  AND Order_Amount < 500;
GO


-- ============================================================================
-- PHASE 3: Operational Filtering & Sorting
-- ============================================================================

-- 1. HR Salary Check: Riders starting with 'A' or 'S' earning 35k - 65k
SELECT 
    Rider_id,
    Rider_name,
    Base_salary
FROM Riders
WHERE (Rider_name LIKE 'A%' OR Rider_name LIKE 'S%')
  AND Base_salary BETWEEN 35000 AND 65000
ORDER BY Base_salary DESC;

-- 2. Top 3 High-Value Delivered Orders
SELECT TOP 3 
    Order_id AS Order_No, 
    Customer_Name AS Client, 
    Order_Amount AS Bill_Amount
FROM Hub_Order
WHERE Status = 'Delivered'
ORDER BY Order_Amount DESC;

-- 3. Bench / Unassigned Riders
SELECT * 
FROM Riders 
WHERE Hub_id IS NULL;
GO


-- ============================================================================
-- PHASE 4: Finance & Management KPIs (Aggregations & Grouping)
-- ============================================================================

-- 1. Hub-Wise Budget & Headcount Report
SELECT 
    Hub_id,
    COUNT(Rider_id) AS Total_Riders,
    SUM(Base_salary) AS Total_Salary_Budget,
    ROUND(AVG(Base_salary), 2) AS Avg_Salary,
    MAX(Base_salary) AS Max_Salary
FROM Riders
WHERE Hub_id IS NOT NULL
GROUP BY Hub_id;

-- 2. Active High-Cost Hubs (>= 2 Riders AND Avg Salary > 40,000)
SELECT 
    Hub_id,
    COUNT(Rider_id) AS Total_Riders,
    SUM(Base_salary) AS Total_Salary_Budget,
    ROUND(AVG(Base_salary), 2) AS Avg_Salary
FROM Riders
WHERE Hub_id IS NOT NULL
GROUP BY Hub_id
HAVING COUNT(Rider_id) >= 2 
   AND AVG(Base_salary) > 40000;
GO


-- ============================================================================
-- PHASE 5: Master Data Pipeline & Quality Audits (Joins & Set Operators)
-- ============================================================================

-- 1. Master Order Tracking Report (3-Table LEFT JOIN)
SELECT 
    o.Order_id,
    o.Customer_Name,
    o.Order_Amount,
    o.Status,
    COALESCE(r.Rider_name, 'Unassigned') AS Rider_Name,
    COALESCE(h.Hub_Name, 'No Hub') AS Hub_Name
FROM Hub_Order o
LEFT JOIN Riders r ON o.Rider_id = r.Rider_id
LEFT JOIN Hub h ON r.Hub_id = h.Hub_id;

-- 2. Empty Hub Audit (ANTI JOIN)
SELECT 
    h.Hub_id,
    h.Hub_Name,
    h.City
FROM Hub h
LEFT JOIN Riders r ON h.Hub_id = r.Hub_id
WHERE r.Rider_id IS NULL;

-- 3. Duplicate Entry Audit (SELF JOIN)
SELECT 
    r1.Rider_id AS Original_ID,
    r2.Rider_id AS Duplicate_ID,
    r1.Rider_name,
    r1.Phone
FROM Riders r1
INNER JOIN Riders r2 
    ON r1.Rider_name = r2.Rider_name 
   AND r1.Phone = r2.Phone
   AND r1.Rider_id < r2.Rider_id;

-- 4A. Rider Cohorts (UNION: Hub 1 OR Salary > 55,000 without duplicates)
SELECT Rider_id, Rider_name, Base_salary
FROM Riders
WHERE Hub_id = 1

UNION

SELECT Rider_id, Rider_name, Base_salary
FROM Riders
WHERE Base_salary > 55000;

-- 4B. Inactive Riders Audit (EXCEPT: Riders with zero active/completed orders)
SELECT Rider_id
FROM Riders

EXCEPT

SELECT Rider_id
FROM Hub_Order
WHERE Rider_id IS NOT NULL;
GO


-- ============================================================================
-- FINAL TABLE VERIFICATION
-- ============================================================================
SELECT * FROM Hub;
SELECT * FROM Riders;
SELECT * FROM Hub_Order;