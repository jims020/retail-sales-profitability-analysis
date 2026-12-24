/*
================================================================================
PROJECT   : Retail Sales, Profitability & Discount Analysis
DATABASE  : RetailSalesDB
TABLE     : dbo.Retail_Sales_Cleaned
TOOL      : Microsoft SQL Server / SQL Server Management Studio

DESCRIPTION
-----------
SQL-based exploratory and business analysis of the cleaned Sample Superstore
retail dataset. The script covers data validation, sales and profitability,
regional and product performance, discount patterns, customer analysis,
shipping performance, and overall business KPIs.

DATASET
-------
Cleaned records : 9,993
Unique orders   : 5,009
Unique customers: 793

NOTES
-----
1. Run this script after importing Retail_Sales_Cleaned into RetailSalesDB.
2. The script does not create, modify, or delete the source analysis table.
3. COUNT(*) represents dataset rows/records, not necessarily unique orders.
   Use COUNT(DISTINCT Order_ID) when counting orders.
4. Discount/profit comparisons show association, not proof of causation.
5. Payment_Mode and Order_Priority are not present in this dataset and are
   therefore not included.
6. Profit Margin = Total Profit / Total Sales * 100.

================================================================================
*/

USE RetailSalesDB;
GO

/*==============================================================================
  SECTION 01 - DATABASE AND DATASET VALIDATION
==============================================================================*/

SELECT DB_NAME() AS CurrentDatabase;
GO

-- 1.1 Confirm that the cleaned analysis table exists.
SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Retail_Sales_Cleaned';
GO

-- 1.2 Inspect the table structure.
EXEC sp_help 'dbo.Retail_Sales_Cleaned';
GO

-- 1.3 Preview the dataset.
SELECT TOP (10) *
FROM dbo.Retail_Sales_Cleaned;
GO

-- 1.4 Validate total records, unique orders, and unique customers.
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    COUNT(DISTINCT Customer_ID) AS TotalCustomers
FROM dbo.Retail_Sales_Cleaned;
GO

-- 1.5 Check missing postal codes.
SELECT COUNT(*) AS MissingPostalCodes
FROM dbo.Retail_Sales_Cleaned
WHERE Postal_Code IS NULL;
GO

/*==============================================================================
  SECTION 02 - OVERALL SALES AND PROFITABILITY
==============================================================================*/

-- 2.1 Overall sales and profit summary.
SELECT
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned;
GO

-- 2.2 Sales range and completeness check.
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(Sales) AS NonNullSales,
    MIN(Sales) AS MinimumSales,
    MAX(Sales) AS MaximumSales,
    SUM(Sales) AS TotalSales
FROM dbo.Retail_Sales_Cleaned;
GO

-- 2.3 Profit range and completeness check.
SELECT
    COUNT(Profit) AS NonNullProfit,
    MIN(Profit) AS MinimumProfit,
    MAX(Profit) AS MaximumProfit,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned;
GO

/*==============================================================================
  SECTION 03 - REGIONAL PERFORMANCE
==============================================================================*/

-- 3.1 Region-wise sales, profit, and profit margin.
SELECT
    Region,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Region
ORDER BY TotalSales DESC;
GO

-- 3.2 Region-wise performance by product category.
SELECT
    Region,
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Region, Category
ORDER BY Region, TotalProfit ASC;
GO

-- 3.3 State-wise sales and profitability.
SELECT
    State,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY State
ORDER BY TotalSales DESC;
GO

-- 3.4 Top 10 cities by sales.
SELECT TOP (10)
    City,
    State,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY City, State
ORDER BY TotalSales DESC;
GO

/*==============================================================================
  SECTION 04 - PRODUCT AND CATEGORY PERFORMANCE
==============================================================================*/

-- 4.1 Category-wise sales and profit.
SELECT
    Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Category
ORDER BY TotalSales DESC;
GO

-- 4.2 Sub-category-wise sales and profit.
SELECT
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Sub_Category
ORDER BY TotalProfit ASC;
GO

-- 4.3 Top 10 most profitable products.
SELECT TOP (10)
    Product_Name,
    Category,
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned
GROUP BY Product_Name, Category, Sub_Category
ORDER BY TotalProfit DESC;
GO

-- 4.4 Top 10 least profitable products.
SELECT TOP (10)
    Product_Name,
    Category,
    Sub_Category,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned
GROUP BY Product_Name, Category, Sub_Category
ORDER BY TotalProfit ASC;
GO

/*==============================================================================
  SECTION 05 - DISCOUNT ANALYSIS
==============================================================================*/

-- 5.1 Discount-wise sales and profitability.
SELECT
    Discount,
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Discount
ORDER BY Discount;
GO

-- 5.2 Category-wise discount and profitability.
SELECT
    Category,
    Discount,
    COUNT(*) AS TotalRecords,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Category, Discount
ORDER BY Category, Discount;
GO

/*==============================================================================
  SECTION 06 - CUSTOMER SEGMENT ANALYSIS
==============================================================================*/

-- 6.1 Sales and profitability by customer segment.
SELECT
    Segment,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Segment
ORDER BY TotalSales DESC;
GO

-- 6.2 Segment-wise performance by product category.
SELECT
    Segment,
    Category,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Segment, Category
ORDER BY Segment, TotalSales DESC;
GO

/*==============================================================================
  SECTION 07 - ORDER AND TIME-BASED ANALYSIS
==============================================================================*/

-- 7.1 Classify orders based on total order profit.
WITH OrderProfit AS
(
    SELECT
        Order_ID,
        SUM(Profit) AS OrderTotalProfit
    FROM dbo.Retail_Sales_Cleaned
    GROUP BY Order_ID
)
SELECT
    CASE
        WHEN OrderTotalProfit > 0 THEN 'Profitable'
        WHEN OrderTotalProfit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END AS OrderStatus,
    COUNT(*) AS TotalOrders
FROM OrderProfit
GROUP BY
    CASE
        WHEN OrderTotalProfit > 0 THEN 'Profitable'
        WHEN OrderTotalProfit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END
ORDER BY TotalOrders DESC;
GO

-- 7.2 Year-wise sales and profitability.
SELECT
    YEAR(Order_Date) AS OrderYear,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY YEAR(Order_Date)
ORDER BY OrderYear;
GO

-- 7.3 Monthly sales and profit trends.
SELECT
    YEAR(Order_Date) AS OrderYear,
    MONTH(Order_Date) AS OrderMonth,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY OrderYear, OrderMonth;
GO

-- 7.4 Quarterly sales and profitability.
SELECT
    YEAR(Order_Date) AS OrderYear,
    DATEPART(QUARTER, Order_Date) AS OrderQuarter,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY YEAR(Order_Date), DATEPART(QUARTER, Order_Date)
ORDER BY OrderYear, OrderQuarter;
GO

/*==============================================================================
  SECTION 08 - SHIPPING PERFORMANCE
==============================================================================*/

-- 8.1 Shipping mode performance.
SELECT
    Ship_Mode,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin,
    ROUND(AVG(CAST(Shipping_Days AS DECIMAL(10, 2))), 2) AS AvgShippingDays
FROM dbo.Retail_Sales_Cleaned
GROUP BY Ship_Mode
ORDER BY TotalSales DESC;
GO

-- 8.2 Shipping days compared with sales and profitability.
SELECT
    Shipping_Days,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Shipping_Days
ORDER BY Shipping_Days;
GO

/*==============================================================================
  SECTION 09 - QUANTITY ANALYSIS
==============================================================================*/

-- 9.1 Quantity-wise sales and profitability.
SELECT
    Quantity,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin
FROM dbo.Retail_Sales_Cleaned
GROUP BY Quantity
ORDER BY Quantity;
GO

/*==============================================================================
  SECTION 10 - CUSTOMER PROFITABILITY
==============================================================================*/

-- 10.1 Top 10 most profitable customers.
SELECT TOP (10)
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned
GROUP BY Customer_ID, Customer_Name
ORDER BY TotalProfit DESC;
GO

-- 10.2 Top 10 least profitable customers.
SELECT TOP (10)
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS UniqueOrders,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.Retail_Sales_Cleaned
GROUP BY Customer_ID, Customer_Name
ORDER BY TotalProfit ASC;
GO

/*==============================================================================
  SECTION 11 - CUSTOMER PURCHASE BEHAVIOUR
==============================================================================*/

-- 11.1 One-time customers vs repeat customers.
WITH CustomerOrders AS
(
    SELECT
        Customer_ID,
        Customer_Name,
        COUNT(DISTINCT Order_ID) AS TotalOrders
    FROM dbo.Retail_Sales_Cleaned
    GROUP BY Customer_ID, Customer_Name
)
SELECT
    CASE
        WHEN TotalOrders = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS CustomerType,
    COUNT(*) AS TotalCustomers,
    SUM(TotalOrders) AS TotalOrders
FROM CustomerOrders
GROUP BY
    CASE
        WHEN TotalOrders = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END
ORDER BY TotalCustomers DESC;
GO

-- 11.2 Customer order frequency distribution.
WITH CustomerOrders AS
(
    SELECT
        Customer_ID,
        COUNT(DISTINCT Order_ID) AS TotalOrders
    FROM dbo.Retail_Sales_Cleaned
    GROUP BY Customer_ID
)
SELECT
    TotalOrders,
    COUNT(*) AS TotalCustomers
FROM CustomerOrders
GROUP BY TotalOrders
ORDER BY TotalOrders;
GO

/*==============================================================================
  SECTION 12 - FINAL BUSINESS KPI SUMMARY
==============================================================================*/

-- 12.1 Consolidated KPIs for the overall retail dataset.
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT Order_ID) AS TotalOrders,
    COUNT(DISTINCT Customer_ID) AS TotalCustomers,
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2) AS ProfitMargin,
    SUM(Quantity) AS TotalQuantity,
    ROUND(AVG(CAST(Shipping_Days AS DECIMAL(10, 2))), 2) AS AvgShippingDays,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END) AS LossMakingRecords
FROM dbo.Retail_Sales_Cleaned;
GO

/*
================================================================================
END OF ANALYSIS
================================================================================
*/
