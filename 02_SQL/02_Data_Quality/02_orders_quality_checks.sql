
USE Olist_Analytics;

-- 1. Check NULL values in all columns

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Purchase_Timestamp,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS Missing_Approval_Timestamp,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS Missing_Carrier_Delivery_Date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_Delivery_Date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS Missing_Estimated_Delivery_Date
FROM Orders;


-- 2. Check duplicate order IDs

SELECT
    order_id,
    COUNT(*) AS order_id_count
FROM Orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- 3. Check delivery dates earlier than purchase dates

SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date
FROM Orders
WHERE order_delivered_customer_date < order_purchase_timestamp;


-- 4. Check approval dates earlier than purchase dates

SELECT
    order_id,
    order_purchase_timestamp,
    order_approved_at
FROM Orders
WHERE order_approved_at < order_purchase_timestamp;


-- 5. Investigate missing approval timestamps by order status

SELECT
    order_status,
    COUNT(*) AS order_count
FROM Orders
WHERE order_approved_at IS NULL
GROUP BY order_status
ORDER BY order_count DESC;


-- 6. Count orders with missing customer delivery dates

SELECT
    COUNT(*) AS Missing_Customer_Delivery_Dates
FROM Orders
WHERE order_delivered_customer_date IS NULL;


-- 7. Count orders with missing carrier delivery dates

SELECT
    COUNT(*) AS Missing_Carrier_Delivery_Dates
FROM Orders
WHERE order_delivered_carrier_date IS NULL;


-- 8. Count orders with missing estimated delivery dates

SELECT
    COUNT(*) AS Missing_Estimated_Delivery_Dates
FROM Orders
WHERE order_estimated_delivery_date IS NULL;


-- 9. Investigate missing carrier delivery dates by order status

SELECT
    order_status,
    COUNT(*) AS order_count
FROM Orders
WHERE order_delivered_carrier_date IS NULL
GROUP BY order_status
ORDER BY order_count DESC;


-- 10. Investigate missing customer delivery dates by order status

SELECT
    order_status,
    COUNT(*) AS order_count
FROM Orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY order_count DESC;


-- 11. Find delivered orders with missing customer delivery dates

SELECT
    order_id,
    order_status,
    order_delivered_customer_date
FROM Orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NULL;


-- 12. Find delivered orders missing both delivery dates

SELECT
    order_id,
    order_status,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM Orders
WHERE order_status = 'delivered'
AND order_delivered_carrier_date IS NULL
AND order_delivered_customer_date IS NULL;


-- 13. Investigate orders with missing approval timestamps

SELECT
    order_id,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_approved_at
FROM Orders
WHERE order_status = 'delivered'
AND order_approved_at IS NULL
AND order_purchase_timestamp IS NOT NULL
AND order_delivered_customer_date IS NOT NULL;
