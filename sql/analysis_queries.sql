USE Retail_Profit_Leakage;
GO


--Gross Margin by SKU


--SELECT Selling_Price 
--FROM Sales_Transactions 
--WHERE TRY_CAST(Selling_Price AS DECIMAL(18,2)) IS NULL 
--AND Selling_Price IS NOT NULL;

--SELECT Unit_Cost 
--FROM Product_Master 
--WHERE TRY_CAST(Unit_Cost AS DECIMAL(18,2)) IS NULL 
-- AND Unit_Cost IS NOT NULL;



SELECT 
    s.SKU_ID,
    SUM(s.Quantity * CAST(NULLIF(LTRIM(RTRIM(s.Selling_Price)), '') AS DECIMAL(18,2))) AS Revenue,
    SUM(s.Quantity * CAST(NULLIF(LTRIM(RTRIM(p.Unit_Cost)), '') AS DECIMAL(18,2))) AS Cost,
    (SUM(s.Quantity * CAST(NULLIF(LTRIM(RTRIM(s.Selling_Price)), '') AS DECIMAL(18,2))) - 
     SUM(s.Quantity * CAST(NULLIF(LTRIM(RTRIM(p.Unit_Cost)), '') AS DECIMAL(18,2)))) AS Gross_Profit
FROM Sales_Transactions s
JOIN Product_Master p ON s.SKU_ID = p.SKU_ID
GROUP BY s.SKU_ID
ORDER BY Gross_Profit DESC;


--Top 10 Profit Leakage SKUs


SELECT TOP 10
    s.SKU_ID,
    SUM(TRY_CAST(s.Discount_Amount AS DECIMAL(18,2))) + 
    SUM(ISNULL(TRY_CAST(r.Refund_Amount AS DECIMAL(18,2)), 0)) AS Profit_Leakage
FROM Sales_Transactions s
LEFT JOIN Returns r ON s.Order_ID = r.Order_ID
GROUP BY s.SKU_ID
ORDER BY Profit_Leakage DESC;


--Stores with Highest Discount Abuse


SELECT 
Store_ID,
SUM(Discount_Amount) AS Total_Discount
FROM Sales_Transactions
GROUP BY Store_ID
ORDER BY Total_Discount DESC;


--Category Wise Return Loss


SELECT 
    p.Category,
    SUM(CAST(NULLIF(r.Refund_Amount, '') AS DECIMAL(18,2))) AS Return_Loss
FROM Returns r
JOIN Product_Master p ON r.SKU_ID = p.SKU_ID
GROUP BY p.Category
ORDER BY Return_Loss DESC;


--Promotion Profitability


SELECT
s.Promo_ID,
SUM(s.Quantity * s.Selling_Price) AS Revenue,
SUM(s.Discount_Amount) AS Discount_Given
FROM Sales_Transactions s
GROUP BY s.Promo_ID
ORDER BY Revenue DESC;


--Vendor Delay Analysis


SELECT
Vendor_ID,
COUNT(*) AS Total_PO,
SUM(CASE 
WHEN Actual_Delivery_Date > Expected_Delivery_Date THEN 1 
ELSE 0 END) AS Delayed_PO
FROM Vendor_Supply
GROUP BY Vendor_ID;

--Stockout Frequency


SELECT
Store_ID,
SKU_ID,
COUNT(*) AS Stockout_Days
FROM Inventory_Daily
WHERE Closing_Stock = 0
GROUP BY Store_ID, SKU_ID
ORDER BY Stockout_Days DESC;


--Customer Cohort Analysis


SELECT 
    FORMAT(CAST(Signup_Date AS DATE), 'yyyy-MM') AS Cohort_Month,
    COUNT(Customer_ID) AS Customers
FROM Customer_Master
GROUP BY FORMAT(CAST(Signup_Date AS DATE), 'yyyy-MM')
ORDER BY Cohort_Month;


--Verify Data Loaded


SELECT TOP 10 * FROM Sales_Transactions;


--SELECT SKU_ID, COUNT(*) 
--FROM Product_Master 
--GROUP BY SKU_ID 
--HAVING COUNT(*) > 1;


-- Fix Sales table columns
ALTER TABLE Sales_Transactions 
ALTER COLUMN Selling_Price DECIMAL(18,2);

ALTER TABLE Sales_Transactions 
ALTER COLUMN Quantity INT;

ALTER TABLE Sales_Transactions 
ALTER COLUMN Discount_Amount DECIMAL(18,2);

-- Fix Returns table columns
ALTER TABLE Returns 
ALTER COLUMN Refund_Amount DECIMAL(18,2);