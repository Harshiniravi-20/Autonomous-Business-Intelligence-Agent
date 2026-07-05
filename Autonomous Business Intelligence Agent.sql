CREATE DATABASE BI_Agent_db;

USE BI_Agent_db;

SHOW TABLES;

DROP TABLE IF EXISTS trips;

SHOW TABLES;

SELECT * FROM trips;

SELECT COUNT(*) FROM trips;

-----------------------
-- Total Revenue --
-----------------------
SELECT SUM(Fare_Amount)
FROM trips;

-------------------
-- Total Trips --
-------------------
SELECT COUNT(*) AS Total_Trips
FROM trips;

--------------------
-- Average Fare ---
--------------------
SELECT AVG(Fare_Amount) AS Avg_Fare
FROM trips;

--------------------------
-- Top Pickup Locations --
--------------------------
SELECT Pick_Location, COUNT(*) AS trips FROM trips
GROUP BY Pick_Location
ORDER BY trips DESC;

------------------------
-- Cancellation Rate --
------------------------
SELECT Ride_Status, COUNT(*) AS Total FROM trips
GROUP BY Ride_Status;

------------------------
-- Payment Analysis ---
-------------------------
SELECT Payment_Type, COUNT(*) AS Transactions FROM trips
GROUP BY Payment_Type;

----------------------
-- Monthly Revenue ---
----------------------
SELECT Month, SUM(Fare_Amount) AS Revenue FROM trips
GROUP BY Month
ORDER BY Month;

