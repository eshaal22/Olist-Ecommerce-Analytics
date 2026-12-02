# Olist E-commerce Analytics — Business Insights

## 1. Monthly Order Trends

### Results

| Year | Month | Total Orders |
|---|---|---:|
| 2016 | September | 4 |
| 2016 | October | 324 |
| 2016 | December | 1 |
| 2017 | January | 800 |
| 2017 | February | 1,780 |
| 2017 | March | 2,682 |
| 2017 | April | 2,404 |
| 2017 | May | 3,700 |
| 2017 | June | 3,245 |
| 2017 | July | 4,026 |
| 2017 | August | 4,331 |
| 2017 | September | 4,285 |
| 2017 | October | 4,631 |
| 2017 | November | 7,544 |
| 2017 | December | 5,673 |
| 2018 | January | 7,269 |
| 2018 | February | 6,728 |
| 2018 | March | 7,211 |
| 2018 | April | 6,939 |
| 2018 | May | 6,873 |
| 2018 | June | 6,167 |
| 2018 | July | 6,292 |
| 2018 | August | 6,512 |
| 2018 | September | 16 |
| 2018 | October | 4 |

### Key Findings
- November 2017 had the highest number of orders, with 7,544.
- January 2018 recorded 7,269 orders.
- Order activity increased significantly during 2017.
- September and October 2018 had very low order counts.

### Business Insight
November 2017 was the busiest month. Businesses can use monthly order trends to plan inventory, staffing, and delivery operations during high-demand periods.

*Note: 2016 and 2018 are partial years in the available dataset.*

---

## 2. Average Delivery Time

### Result

**Average Delivery Time: 12.50 days**

### Key Finding
Orders took approximately 12.50 days on average from purchase to customer delivery.

### Business Insight
The average delivery time was around 12.5 days. Businesses can use this result to evaluate delivery efficiency and identify opportunities to reduce delivery delays.

## 3. Order Status Distribution

### Results

| Order Status | Total Orders |
|---|---:|
| Created | 5 |
| Shipped | 1,107 |
| Canceled | 625 |
| Approved | 2 |
| Processing | 301 |
| Unavailable | 609 |
| Delivered | 96,478 |
| Invoiced | 314 |
| **Total** | **99,441** |

### Key Findings
- 96,478 orders were delivered.
- Approximately 97.02% of all orders were delivered.
- 625 orders were canceled.
- 609 orders were unavailable.

### Business Insight
The dataset shows a high order fulfillment rate. Businesses should also monitor canceled, unavailable, and pending orders to identify operational issues.

---

## 4. Orders Placed in 2017

### Result

**Total Orders: 45,101**

### Key Finding
A total of 45,101 orders were placed during 2017.

### Business Insight
The number of orders indicates substantial business activity during 2017. This information can help businesses understand annual order volume.

---

## 5. Late Deliveries

### Results

| Order Status | Late Orders |
|---|---:|
| Delivered | 7,826 |
| Canceled | 1 |
| **Total** | **7,827** |

### Key Findings
- 7,826 delivered orders had actual delivery dates later than estimated dates.
- One canceled order also had a customer delivery timestamp later than its estimated date.

### Business Insight
Late deliveries indicate an opportunity to improve logistics and delivery operations. The canceled record should be investigated separately because it has a delivery timestamp.

---

## 6. Average Order Approval Time

### Result

**Average Approval Time: 0.52 days**

Approximately 12.44 hours.

### Key Finding
Orders took approximately 0.52 days on average between purchase and approval.

### Business Insight
The average approval time was less than one day, indicating relatively quick order approval.

---

## 7. Average Carrier Handover Time

### Result

**Average Carrier Handover Time: 3.22 days**

### Key Finding
Orders took approximately 3.22 days on average between purchase and carrier handover.

### Business Insight
Reducing the time between purchase and carrier handover could improve the overall delivery process.

---

## 8. Delivered vs Not Delivered Orders

### Results

| Delivery Status | Total Orders |
|---|---:|
| Delivered | 96,478 |
| Not Delivered | 2,963 |
| **Total** | **99,441** |

### Key Findings
- Approximately 97.02% of orders were delivered.
- Approximately 2.98% were not delivered.

### Business Insight
Most orders were successfully delivered. The remaining orders should be monitored to understand cancellations, unavailable orders, and orders still in progress.

*Note: Not Delivered includes all statuses other than delivered. It does not mean every order failed.*

---

## 9. On-Time vs Late Deliveries

### Results

| Delivery Performance | Total Orders |
|---|---:|
| On Time | 88,649 |
| Late | 7,827 |
| **Total** | **96,476** |

### Key Findings
- Approximately 91.89% of records in this comparison were on time.
- Approximately 8.11% were late.

### Business Insight
Most orders with available customer delivery timestamps were delivered on or before their estimated delivery dates. Late deliveries indicate an opportunity to improve delivery performance.

*Note: This query includes all records with a customer delivery timestamp, not only orders whose status is delivered.*

---

## 10. Average Delivery Time by Year

### Results

| Year | Average Delivery Days |
|---|---:|
| 2016 | 19.69 |
| 2017 | 12.98 |
| 2018 | 12.06 |

### Key Findings
- 2016 had the highest average delivery time.
- Average delivery time decreased in 2017.
- 2018 recorded the lowest average delivery time.

### Business Insight
Average delivery time decreased from approximately 19.69 days in 2016 to 12.06 days in 2018, suggesting an improvement in delivery speed over the available period.

*Note: These figures are based on available records for each year, and 2016 and 2018 are partial years.*

---

## Overall Conclusion

The SQL analysis of the Olist E-commerce Orders dataset revealed the following business insights:

1. A total of 99,441 orders were analyzed.
2. Approximately 97.02% of orders were delivered.
3. November 2017 was the busiest month, with 7,544 orders.
4. Average order approval time was approximately 0.52 days.
5. Average carrier handover time was approximately 3.22 days.
6. Approximately 91.89% of records in the delivery comparison were on time.
7. Average delivery time decreased between 2016 and 2018.

These findings help businesses understand order activity, monitor delivery performance, and identify opportunities to improve operational efficiency.

---

*This report is based on SQL analysis of the Olist E-commerce Orders dataset. Results are subject to the available data and its quality limitations.*