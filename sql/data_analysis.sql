-- =========================================
-- SALES DATA ANALYSIS USING SQL
-- Dataset: Sample Superstore
-- =========================================


-- =========================================
-- 1. VIEW SAMPLE DATA
-- =========================================

SELECT * 
FROM "Sample - Superstore"
LIMIT 10;


-- =========================================
-- 2. COUNT TOTAL ROWS
-- =========================================

SELECT COUNT(*) AS Total_Rows
FROM "Sample - Superstore";


-- =========================================
-- 3. VIEW TABLE SCHEMA
-- =========================================

PRAGMA table_info("Sample - Superstore");


-- =========================================
-- 4. VIEW DISTINCT REGIONS
-- =========================================

SELECT DISTINCT Region
FROM "Sample - Superstore";


-- =========================================
-- 5. VIEW DISTINCT CATEGORIES
-- =========================================

SELECT DISTINCT Category
FROM "Sample - Superstore";


-- =========================================
-- 6. CHECK NULL VALUES IN SALES COLUMN
-- =========================================

SELECT *
FROM "Sample - Superstore"
WHERE Sales IS NULL;


-- =========================================
-- 7. FILTER DATA FOR WEST REGION
-- =========================================

SELECT *
FROM "Sample - Superstore"
WHERE Region = 'West';


-- =========================================
-- 8. FILTER PRODUCTS WITH SALES > 1000
-- =========================================

SELECT *
FROM "Sample - Superstore"
WHERE Sales > 1000;


-- =========================================
-- 9. FILTER TECHNOLOGY CATEGORY
-- =========================================

SELECT *
FROM "Sample - Superstore"
WHERE Category = 'Technology';


-- =========================================
-- 10. TOTAL SALES BY REGION
-- =========================================

SELECT Region,
       SUM(Sales) AS Total_Sales
FROM "Sample - Superstore"
GROUP BY Region;


-- =========================================
-- 11. AVERAGE SALES BY CATEGORY
-- =========================================

SELECT Category,
       AVG(Sales) AS Average_Sales
FROM "Sample - Superstore"
GROUP BY Category;


-- =========================================
-- 12. TOP 5 PRODUCTS BY SALES
-- =========================================

SELECT "Product Name",
       SUM(Sales) AS Total_Sales
FROM "Sample - Superstore"
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 5;


-- =========================================
-- 13. TOP 10 CUSTOMERS BY SALES
-- =========================================

SELECT "Customer Name",
       SUM(Sales) AS Total_Spent
FROM "Sample - Superstore"
GROUP BY "Customer Name"
ORDER BY Total_Spent DESC
LIMIT 10;


-- =========================================
-- 14. MONTHLY SALES TREND
-- =========================================

SELECT strftime('%Y-%m', "Order Date") AS Month,
       SUM(Sales) AS Monthly_Sales
FROM "Sample - Superstore"
GROUP BY Month
ORDER BY Month;


-- =========================================
-- 15. FIND DUPLICATE ORDER IDS
-- =========================================

SELECT "Order ID",
       COUNT(*) AS Duplicate_Count
FROM "Sample - Superstore"
GROUP BY "Order ID"
HAVING COUNT(*) > 1;


-- =========================================
-- 16. DATA QUALITY VALIDATION
-- =========================================

SELECT COUNT(*) AS Null_Customer_Names
FROM "Sample - Superstore"
WHERE "Customer Name" IS NULL;