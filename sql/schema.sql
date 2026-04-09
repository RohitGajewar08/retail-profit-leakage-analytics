--CREATE DATABASE Retail_Profit_Leakage;
--GO


USE Retail_Profit_Leakage;
GO


-- SALES TRANSACTIONS TABLE


CREATE TABLE Sales_Transactions (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Store_ID VARCHAR(20),
    Customer_ID VARCHAR(20),
    SKU_ID VARCHAR(20),
    Quantity INT,
    Selling_Price DECIMAL(10,2),
    Discount_Amount DECIMAL(10,2),
    Promo_ID VARCHAR(20),
    Delivery_Type VARCHAR(50),
    Payment_Mode VARCHAR(50),
    Order_Status VARCHAR(20)
);


-- PRODUCT MASTER


CREATE TABLE Product_Master (
    SKU_ID VARCHAR(20) PRIMARY KEY,
    SKU_Name VARCHAR(200),
    Category VARCHAR(100),
    Sub_Category VARCHAR(100),
    Brand VARCHAR(100),
    Unit_Cost DECIMAL(10,2),
    MRP DECIMAL(10,2),
    Tax_Percent DECIMAL(5,2)
);


-- CUSTOMER MASTER


CREATE TABLE Customer_Master (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    City VARCHAR(100),
    Signup_Date DATE,
    Customer_Type VARCHAR(20)
);


-- INVENTORY DAILY


CREATE TABLE Inventory_Daily (
    Date DATE,
    Store_ID VARCHAR(20),
    SKU_ID VARCHAR(20),
    Opening_Stock INT,
    Closing_Stock INT,
    Reorder_Level INT,
    Warehouse_Stock INT
);


-- RETURNS TABLE


CREATE TABLE Returns (
    Return_ID VARCHAR(20),
    Order_ID VARCHAR(20),
    SKU_ID VARCHAR(20),
    Return_Date DATE,
    Return_Reason VARCHAR(200),
    Refund_Amount DECIMAL(10,2),
    Return_Status VARCHAR(20)
);


-- VENDOR SUPPLY


CREATE TABLE Vendor_Supply (
    PO_ID VARCHAR(20),
    Vendor_ID VARCHAR(20),
    SKU_ID VARCHAR(20),
    Store_ID VARCHAR(20),
    PO_Date DATE,
    Expected_Delivery_Date DATE,
    Actual_Delivery_Date DATE,
    Supplied_Quantity INT,
    Procurement_Cost DECIMAL(10,2)
);


-- PROMOTIONS TABLE


CREATE TABLE Promotions (
    Promo_ID VARCHAR(20) PRIMARY KEY,
    Promo_Type VARCHAR(50),
    Start_Date DATE,
    End_Date DATE,
    Target_Category VARCHAR(100),
    Promo_Budget DECIMAL(12,2)
);

ALTER TABLE Sales_Transactions 
ALTER COLUMN Quantity DECIMAL(18,2);

