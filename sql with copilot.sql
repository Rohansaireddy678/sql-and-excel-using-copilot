-- Created by GitHub Copilot in SSMS - review carefully before executing

-- Create the SalesData table
CREATE TABLE SalesData (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    City NVARCHAR(100) NOT NULL,
    PurchaseAmount DECIMAL(10, 2) NOT NULL,
    PurchaseDate DATE NOT NULL
);

-- Insert 10,000 rows of random data
WITH RandomData AS (
    SELECT TOP 10000
        ROW_NUMBER() OVER (ORDER BY @@SPID) AS RowNum,
        -- Random Names
        CASE (ABS(CHECKSUM(NEWID())) % 20)
            WHEN 0 THEN 'John Smith' WHEN 1 THEN 'Sarah Johnson' WHEN 2 THEN 'Michael Brown'
            WHEN 3 THEN 'Emily Davis' WHEN 4 THEN 'David Wilson' WHEN 5 THEN 'Jessica Martinez'
            WHEN 6 THEN 'James Anderson' WHEN 7 THEN 'Amanda Taylor' WHEN 8 THEN 'Robert Thomas'
            WHEN 9 THEN 'Michelle Jackson' WHEN 10 THEN 'William White' WHEN 11 THEN 'Lisa Harris'
            WHEN 12 THEN 'Christopher Martin' WHEN 13 THEN 'Jennifer Lee' WHEN 14 THEN 'Daniel Lewis'
            WHEN 15 THEN 'Maria Walker' WHEN 16 THEN 'Matthew Hall' WHEN 17 THEN 'Karen Allen'
            WHEN 18 THEN 'Mark Young' ELSE 'Patricia King'
        END AS RandomName,
        -- Random Age (18-80)
        18 + (ABS(CHECKSUM(NEWID())) % 63) AS RandomAge,
        -- Random Cities
        CASE (ABS(CHECKSUM(NEWID())) % 10)
            WHEN 0 THEN 'New York' WHEN 1 THEN 'Los Angeles' WHEN 2 THEN 'Chicago'
            WHEN 3 THEN 'Houston' WHEN 4 THEN 'Phoenix' WHEN 5 THEN 'Philadelphia'
            WHEN 6 THEN 'San Antonio' WHEN 7 THEN 'San Diego' WHEN 8 THEN 'Dallas'
            ELSE 'San Jose'
        END AS RandomCity,
        -- Random Purchase Amount (10.00 - 5000.00)
        CAST(10.00 + (ABS(CHECKSUM(NEWID())) % 50000) / 10.0 AS DECIMAL(10, 2)) AS RandomAmount,
        -- Random Purchase Date (last 2 years)
        CAST(DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 730), CAST(GETDATE() AS DATE)) AS DATE) AS RandomDate
    FROM sys.objects
)
INSERT INTO SalesData (Name, Age, City, PurchaseAmount, PurchaseDate)
SELECT RandomName, RandomAge, RandomCity, RandomAmount, RandomDate
FROM RandomData;

select * from SalesData;
