
-- 1. Insert data into sandp500 table
INSERT INTO sandp500 VALUES
('Mike', 'Apple', 1000, 10),
('John', 'Exxon', 2400, 25),
('Edward', 'Tesla', 2000, 17);

-- 2. Insert data into russell2000 table
INSERT INTO russell2000 VALUES
('Mike', 'GKOS', 650),
('John', 'FROG', 240),
('Edward', 'BTSG', 230);

-- 3. Create the View
CREATE VIEW JOINEDTABLE AS
SELECT
    sandp500.stock2,
    sandp500.revenue2,
    sandp500.profit2,
    russell2000.stock1,
    russell2000.revenue1
FROM sandp500
INNER JOIN russell2000
    ON sandp500.investor = russell2000.investor;

-- 4. Query the View to see the result
SELECT * 
FROM JOINEDTABLE;

-- 5. count revenue1
SELECT SUM(revenue1)
FROM JOINEDTABLE;


-- 6. Sum revenue1 and revenue2 together
SELECT SUM(revenue1 + revenue2) AS total_combined_revenue
FROM JOINEDTABLE;





