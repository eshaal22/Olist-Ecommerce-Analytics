# Data Quality Report

## 1. Overview

This report summarizes the data quality checks performed on the Olist E-commerce `Orders` table.

The purpose was to identify missing values, duplicate records, invalid timestamps, and inconsistencies in order information.

## 2. Dataset Summary

| Description | Result |
|---|---:|
| Total Records | 99,441 |
| Duplicate Order IDs | 0 |
| Unique Order IDs | 99,441 |

No duplicate `order_id` values were found.

## 3. Missing Values Analysis

The following missing values were identified:

| Column | Missing Values |
|---|---:|
| order_approved_at | 160 |
| order_delivered_carrier_date | 1,783 |
| order_delivered_customer_date | 2,965 |
| order_estimated_delivery_date | 0 |

The remaining columns had no missing values.

## 4. Order Status Distribution

The dataset contains the following order statuses:

| Order Status | Total Records |
|---|---:|
| delivered | 96,478 |
| shipped | 1,107 |
| canceled | 625 |
| unavailable | 609 |
| invoiced | 314 |
| processing | 301 |
| created | 5 |
| approved | 2 |

## 5. Missing Approval Timestamps

A total of 160 orders had missing approval timestamps.

The missing values were distributed as follows:

| Order Status | Missing Approval Timestamps |
|---|---:|
| canceled | 141 |
| delivered | 14 |
| created | 5 |
| **Total** | **160** |

The 14 delivered orders were investigated. These records had purchase, carrier delivery, and customer delivery timestamps available.

## 6. Suspicious Timestamp Analysis

A check was performed to identify records where the carrier delivery timestamp was earlier than the purchase timestamp.

**Result: 166 suspicious records.**

These records were investigated because a carrier delivery timestamp would normally be expected to occur after the purchase timestamp.

Some records showed only a small time difference, while others had much larger differences.

The records were flagged for further investigation rather than having their timestamps changed.

## 7. Missing Customer Delivery Timestamps

A total of 2,965 records had missing customer delivery timestamps.

Further investigation of delivered orders found:

- 8 delivered orders had missing customer delivery timestamps.
- 7 of these records had carrier delivery timestamps available.
- 1 record had both carrier and customer delivery timestamps missing.

Missing timestamps were retained because their correct values could not be determined from the available data.

## 8. Data Quality Summary

The main issues identified were:

- Missing approval timestamps.
- Missing carrier delivery timestamps.
- Missing customer delivery timestamps.
- Carrier delivery timestamps earlier than purchase timestamps.
- Delivered orders with missing delivery information.

No duplicate order IDs were identified.

## 9. Conclusion

The data quality checks helped identify missing values and suspicious timestamp records in the Olist Orders dataset.

The findings were investigated before proceeding with data cleaning. Missing or suspicious timestamps were not replaced with invented values.

The original dataset was preserved, and a separate working table was used for further cleaning and analysis.