
USE Olist_Analytics;


-- 1. Create a separate working copy
-- Run this section only once.

SELECT *
INTO Orders_Clean
FROM Orders;


-- 2. Compare original and working table row counts

SELECT
    COUNT(*) AS Total_Orders
FROM Orders;

SELECT
    COUNT(*) AS Total_Orders_Clean
FROM Orders_Clean;


-- 3. Check NULL values in the working table

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Purchase_Timestamp,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS Missing_Approval_Timestamp,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS Missing_Carrier_Delivery_Date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_Delivery_Date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS Missing_Estimated_Delivery_Date
FROM Orders_Clean;

