--Business Question: How many orders were placed each month?
select 
year(purchase_date) as order_year,
month(purchase_date) as order_month,
count(order_id) as total_orders
from Orders_Clean
group by
year(purchase_date),
month(purchase_date)
order by
order_year,
order_month;

--Business Question: How many days does it take for an order to reach the customer after purchase?
SELECT
    AVG(CAST(DATEDIFF(DAY, purchase_date, customer_delivery_timestamp) AS FLOAT))
        AS Average_Delivery_Days
FROM Orders_Clean
WHERE customer_delivery_timestamp IS NOT NULL;

--Business Question: How many orders are in each status?
SELECT
order_status,
count(order_id) as total_orders
from Orders_Clean
group by order_status;

--Business Question: How many orders were placed in 2017?
SELECT
    COUNT(order_id) AS total_orders_2017
from orders_clean
WHERE YEAR(purchase_date) = 2017;

--Business Question: How many orders were delivered after their estimated delivery date?
SELECT
order_status,
count(order_id) as total_orders_delayed
from orders_clean
WHERE customer_delivery_timestamp > estimated_delivery_timestamp
group by order_status;

--Business Question: How many days does it take to approve an order after purchase?
SELECT
    AVG(CAST(DATEDIFF(DAY, purchase_date, approval_date) AS FLOAT))
        AS Average_Approval_Days
FROM Orders_Clean
WHERE approval_date IS NOT NULL;

--Business Question: How many days does it take for an order to reach the carrier after purchase?
SELECT
    AVG(CAST(DATEDIFF(DAY, purchase_date, carrier_delivery_timestamp) AS FLOAT))
        AS Average_Carrier_Delivery_Days
FROM Orders_Clean
WHERE carrier_delivery_timestamp IS NOT NULL;

--Business Question: How many orders were delivered compared to orders that were not delivered?
SELECT
    CASE
        WHEN order_status = 'delivered' THEN 'Delivered'
        ELSE 'Not Delivered'
    END AS delivery_status,
    COUNT(order_id) AS total_orders
FROM Orders_Clean
GROUP BY
    CASE
        WHEN order_status = 'delivered' THEN 'Delivered'
        ELSE 'Not Delivered'
    END;

--Business Question: How many orders were delivered on time and how many were delivered late?
SELECT
    CASE
        WHEN customer_delivery_timestamp <= estimated_delivery_timestamp
        THEN 'On Time'
        ELSE 'Late'
    END AS delivery_performance,
    COUNT(order_id) AS total_orders
FROM Orders_Clean
WHERE customer_delivery_timestamp IS NOT NULL
GROUP BY
    CASE
        WHEN customer_delivery_timestamp <= estimated_delivery_timestamp
        THEN 'On Time'
        ELSE 'Late'
    END;

--Business Question: How does average delivery time change each year?
SELECT
    YEAR(purchase_date) AS Order_Year,
    AVG(CAST(DATEDIFF(
        DAY,
        purchase_date,
        customer_delivery_timestamp
    ) AS FLOAT)) AS Average_Delivery_Days
FROM Orders_Clean
WHERE customer_delivery_timestamp IS NOT NULL
GROUP BY YEAR(purchase_date)
ORDER BY Order_Year;