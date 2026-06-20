-- =========================================
-- SUPERSTORE SALES ANALYSIS
-- =========================================

-- Total Records
SELECT COUNT(*) AS Total_Records
FROM superstore;


-- Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM superstore;


-- Average Sales
SELECT AVG(Sales) AS Average_Sale
FROM superstore;


-- Highest Sale
SELECT MAX(Sales) AS Highest_Sale
FROM superstore;


-- Lowest Sale
SELECT MIN(Sales) AS Lowest_Sale
FROM superstore;


-- Revenue by Category
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;


-- Revenue by Category (Highest First)
SELECT Category,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;


-- Top 5 States by Revenue
SELECT State,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 5;


-- Revenue by Region
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;


-- Technology Sales Only
SELECT SUM(Sales) AS Technology_Sales
FROM superstore
WHERE Category = 'Technology';


-- California Revenue Only
SELECT SUM(Sales) AS California_Revenue
FROM superstore
WHERE State = 'California';


-- Top 5 Technology Products
SELECT "Product Name",
       SUM(Sales) AS Revenue
FROM superstore
WHERE Category = 'Technology'
GROUP BY "Product Name"
ORDER BY Revenue DESC
LIMIT 5;

-- California Technology Sales
SELECT SUM(Sales) AS California_Tech_Sales
FROM superstore
WHERE State = 'California'
AND Category = 'Technology';


-- Unique Categories
SELECT DISTINCT Category
FROM superstore;


-- Number of Unique States
SELECT COUNT(DISTINCT State) AS Unique_States
FROM superstore;

--Top 5 States by Revenue
SELECT State,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 5;

-- California Orders
SELECT *
FROM superstore
WHERE State = 'California';

-- Top 5 Customers By Revenue
SELECT 
	"Customer Name",
	SUM(Sales) AS "Total Sales"
FROM 
	superstore
GROUP BY
	"Customer Name"
ORDER BY
	"Total Sales" DESC
LIMIT 5;

-- Top 5 Customers By Revenue In California
SELECT
	"Customer Name",
	SUM(Sales) AS Total_Sales
FROM 
	superstore
WHERE 
	State = 'California'
GROUP BY
	"Customer Name"
ORDER BY
	Total_Sales DESC
LIMIT 5;

-- Top 5 States By Technology Revenue
SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM
    superstore
WHERE
    Category = 'Technology'
GROUP BY
    State
ORDER BY
    Total_Sales DESC
LIMIT 5;

-- Number of Orders From California
SELECT
    COUNT(*) AS Total_Orders
FROM
    superstore
WHERE
    State = 'California';

-- Orders Per State
SELECT
    State,
    COUNT(*) AS Total_Orders
FROM
    superstore
GROUP BY
    State
ORDER BY
    Total_Orders DESC;

-- Average Sales Across Entire Dataset
SELECT
    AVG(Sales) AS Average_Sales
FROM
    superstore;

-- Top 5 States By Average Sale Value
SELECT
    State,
    AVG(Sales) AS Average_Sales
FROM
    superstore
GROUP BY
    State
ORDER BY
    Average_Sales DESC
LIMIT 5;

-- Highest Sale Ever Made
SELECT
    MAX(Sales) AS Highest_Sale
FROM superstore;

-- Lowest Sale Ever Made
SELECT
    MIN(Sales) AS Lowest_Sale
FROM superstore;

-- WHERE vs HAVING
-- WHERE filters rows before grouping
SELECT
    State,
    SUM(Sales)
FROM
    superstore
WHERE
    State = 'California'
GROUP BY
    State;

-- HAVING filters groups after grouping
SELECT
    State,
    SUM(Sales) AS Total_sales
FROM
    superstore
GROUP BY
    State
HAVING
    SUM(Sales) > 100000;

-- Count records per category in California
SELECT
    Category,
    COUNT(*) AS Total_Records
FROM
    superstore
WHERE
    State = 'California'
GROUP BY
    Category;