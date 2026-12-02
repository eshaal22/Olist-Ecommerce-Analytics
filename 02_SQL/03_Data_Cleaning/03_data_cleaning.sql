
USE Olist_Analytics;

--------------------------------------------------
-- 1. CREATE A SEPARATE WORKING TABLE
-- Run only once.
--------------------------------------------------

SELECT *
INTO Orders_Clean
FROM Orders;


--------------------------------------------------
-- 2. COMPARE ORIGINAL AND CLEANED ROW COUNTS
--------------------------------------------------

SELECT COUNT(*) AS Total_Orders
FROM Orders;

SELECT COUNT(*) AS Total_Orders_Clean
FROM Orders_Clean;


--------------------------------------------------
-- 3. CHECK MISSING VALUES
-- Run before renaming columns.
--------------------------------------------------

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Purchase_Date,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS Missing_Approval_Date,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS Missing_Carrier_Delivery,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_Delivery,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS Missing_Estimated_Delivery
FROM Orders_Clean;


--------------------------------------------------
-- 4. RENAME COLUMNS
-- Run only once.
--------------------------------------------------

EXEC sp_rename 'Orders_Clean.order_purchase_timestamp', 'purchase_date', 'COLUMN';

EXEC sp_rename 'Orders_Clean.order_approved_at', 'approval_date', 'COLUMN';

EXEC sp_rename 'Orders_Clean.order_delivered_carrier_date', 'carrier_delivery_timestamp', 'COLUMN';

EXEC sp_rename 'Orders_Clean.order_delivered_customer_date', 'customer_delivery_timestamp', 'COLUMN';

EXEC sp_rename 'Orders_Clean.order_estimated_delivery_date', 'estimated_delivery_timestamp', 'COLUMN';


--------------------------------------------------
-- 5. PREVIEW CLEANED TABLE
--------------------------------------------------

SELECT TOP 10 *
FROM Orders_Clean;


--------------------------------------------------
-- 6. CHECK MISSING APPROVAL DATES BY STATUS
--------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS Missing_Approval_Dates
FROM Orders_Clean
WHERE approval_date IS NULL
GROUP BY order_status
ORDER BY Missing_Approval_Dates DESC;


--------------------------------------------------
-- 7. INVESTIGATE DELIVERED ORDERS
-- WITH MISSING APPROVAL DATES
--------------------------------------------------

SELECT
    order_status,
    carrier_delivery_timestamp,
    customer_delivery_timestamp,
    purchase_date
FROM Orders_Clean
WHERE approval_date IS NULL
AND order_status = 'delivered';


--------------------------------------------------
-- 8. FIND SUSPICIOUS CARRIER TIMESTAMPS
-- Carrier delivery before purchase
--------------------------------------------------

SELECT
    order_id,
    purchase_date,
    carrier_delivery_timestamp
FROM Orders_Clean
WHERE carrier_delivery_timestamp < purchase_date
ORDER BY carrier_delivery_timestamp ASC;


--------------------------------------------------
-- 9. COUNT SUSPICIOUS ORDERS AND CALCULATE PERCENTAGE
--------------------------------------------------

SELECT
    COUNT(*) AS Suspicious_Orders,
    COUNT(*) * 100.0 / 99441 AS Percentage
FROM Orders_Clean
WHERE carrier_delivery_timestamp < purchase_date;


--------------------------------------------------
-- 10. PREVIEW FIRST 10 SUSPICIOUS ORDERS
--------------------------------------------------

SELECT TOP 10
    order_id,
    purchase_date,
    carrier_delivery_timestamp,
    customer_delivery_timestamp,
    order_status
FROM Orders_Clean
WHERE carrier_delivery_timestamp < purchase_date
ORDER BY carrier_delivery_timestamp ASC;


--------------------------------------------------
-- 11. GROUP SUSPICIOUS ORDERS BY STATUS
--------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS Suspicious_Orders
FROM Orders_Clean
WHERE carrier_delivery_timestamp < purchase_date
GROUP BY order_status
ORDER BY Suspicious_Orders DESC;


--------------------------------------------------
-- 12. CHECK MISSING CUSTOMER DELIVERY DATES
-- AMONG SUSPICIOUS ORDERS
--------------------------------------------------

SELECT
    order_status,
    COUNT(*) AS Missing_Customer_Delivery
FROM Orders_Clean
WHERE carrier_delivery_timestamp < purchase_date
AND customer_delivery_timestamp IS NULL
GROUP BY order_status;


--------------------------------------------------
-- 13. CHECK DELIVERED ORDERS
-- WITH MISSING CUSTOMER DELIVERY DATES
--------------------------------------------------

SELECT
    COUNT(*) AS Missing_Delivered_Dates
FROM Orders_Clean
WHERE order_status = 'delivered'
AND customer_delivery_timestamp IS NULL;


--------------------------------------------------
-- 14. INVESTIGATE THE MISSING DELIVERY RECORDS
--------------------------------------------------

SELECT
    order_id,
    purchase_date,
    carrier_delivery_timestamp,
    customer_delivery_timestamp,
    order_status
FROM Orders_Clean
WHERE order_status = 'delivered'
AND customer_delivery_timestamp IS NULL;


--------------------------------------------------
-- 15. ADD A COLUMN TO FLAG TIMESTAMP ISSUES
-- Run only once.
--------------------------------------------------

ALTER TABLE Orders_Clean
ADD timestamp_issue VARCHAR(50);


--------------------------------------------------
-- 16. FLAG SUSPICIOUS TIMESTAMPS
--------------------------------------------------

UPDATE Orders_Clean
SET timestamp_issue = 'Carrier before purchase'
WHERE carrier_delivery_timestamp < purchase_date;


--------------------------------------------------
-- 17. VERIFY TIMESTAMP FLAGS
--------------------------------------------------

SELECT
    timestamp_issue,
    COUNT(*) AS Total_Orders
FROM Orders_Clean
GROUP BY timestamp_issue;


--------------------------------------------------
-- 18. COUNT TOTAL AND FLAGGED ORDERS
--------------------------------------------------

SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        CASE
            WHEN timestamp_issue IS NOT NULL THEN 1
            ELSE 0
        END
    ) AS Flagged_Orders
FROM Orders_Clean;


--------------------------------------------------
-- 19. FINAL ROW COUNT VALIDATION
--------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM Orders) AS Original_Rows,
    (SELECT COUNT(*) FROM Orders_Clean) AS Cleaned_Rows;


--------------------------------------------------
-- 20. FINAL TABLE PREVIEW
--------------------------------------------------

SELECT TOP 5 *
FROM Orders_Clean;
