CREATE TABLE Rides (
    RideID INT PRIMARY KEY,
    DriverName VARCHAR(50),
    RideDate DATE,
    FareEarned INT
);
INSERT INTO Rides (RideID, DriverName, RideDate, FareEarned) VALUES
(1, 'Ali', '2024-05-01', 500),
(2, 'Ali', '2024-05-02', 300),
(3, 'Ali', '2024-05-03', 400),
(4, 'Ahmed', '2024-05-01', 600),
(5, 'Ahmed', '2024-05-02', 200),
(6, 'Ahmed', '2024-05-04', 500);
SELECT
    RideID,
    DriverName,
    RideDate,
    FareEarned,
    SUM(FareEarned) OVER(
        PARTITION BY DriverName
        ORDER BY RideDate
    ) AS RunningTotal
FROM Rides;