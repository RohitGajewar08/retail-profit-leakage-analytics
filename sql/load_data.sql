USE Retail_Profit_Leakage;
GO

-- SALES TRANSACTIONS

BULK INSERT Sales_Transactions
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Sales_Transactions.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2
);
GO

-- PRODUCT MASTER

BULK INSERT Product_Master
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Product_Master.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);

-- CUSTOMER MASTER

BULK INSERT Customer_Master
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Customer_Master.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);

-- INVENTORY DAILY

BULK INSERT Inventory_Daily
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Inventory_Daily.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);

-- RETURNS

BULK INSERT Returns
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Returns.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);

-- VENDOR SUPPLY

BULK INSERT Vendor_Supply
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Vendor_Supply.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);

-- PROMOTIONS

BULK INSERT Promotions
FROM 'C:\Users\rohit\Downloads\Retail_Profit_Leakage_Project\data\Promotions.csv'
WITH (
    FORMAT='CSV',
    FIRSTROW=2,
    FIELDTERMINATOR=',',
    ROWTERMINATOR='\n'
);