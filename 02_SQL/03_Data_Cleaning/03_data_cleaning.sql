
SELECT * INTO
Orders_Clean
FROM Orders;

select count(*) as Total_Orders
from orders;

select count(*) as 
total_orders_clean
from orders_clean;

SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Purchase_Timestamp,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Approved_At,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Delivered_Carrier_Date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Delivered_Customer_Date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Estimated_Delivery_Date
FROM Orders_Clean;

SELECT
    order_status,
    COUNT(*) AS order_status_count
FROM Orders_Clean
WHERE order_delivered_carrier_date IS NULL
GROUP BY order_status
ORDER BY order_status_count DESC;

--If a package has been handed to the delivery company but the customer hasn't received it yet, which column could be NULL?
SELECT
order_status,
    COUNT(*) AS order_status_count 
FROM Orders_Clean
where order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY order_status_count DESC;

--write a query to display their order_id, order_status, and order_delivered_customer_date?
select order_id,order_status, order_delivered_customer_date
from Orders_Clean
where order_status= 'delivered' AND order_delivered_customer_date IS NULL;

SELECT
    order_id,
    order_status,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM Orders_Clean
WHERE order_status = 'delivered'
AND order_delivered_carrier_date IS NULL
AND order_delivered_customer_date IS NULL;