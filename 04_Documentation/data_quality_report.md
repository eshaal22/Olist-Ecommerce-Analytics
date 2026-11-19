Missing Values Analysis
The Orders dataset was checked for missing values across all 8 columns.

| Column | Missing Values |

| Order ID | 0 |
| Customer ID | 0 |
| Order Status | 0 |
| Purchase Timestamp | 0 |
| Approved At | 160 |
| Carrier Delivery Date | 1,783 |
| Customer Delivery Date | 2,965 |
| Estimated Delivery Date | 0 |

Key Findings
- No missing Order IDs, Customer IDs, or Order Status values were found.
- 160 orders have missing approval timestamps.
- 1,783 orders have missing carrier delivery dates.
- 2,965 orders have missing customer delivery dates.
- No estimated delivery dates are missing.

Missing delivery dates may be related to orders that were not delivered or incomplete records. These values should be investigated before cleaning.

### Investigation: Delivered Orders with Missing Delivery Dates

A total of 8 orders have a `delivered` status but a missing `order_delivered_customer_date`.

These records indicate a possible inconsistency in the source dataset.

**Action:** Keep these records unchanged and flag them for further investigation. Do not invent replacement delivery dates or delete the orders.

### Investigation: Overlapping Missing Delivery Dates

One delivered order (`2d858f451373b04fb5c984a1cc2defaf`) has both a missing carrier delivery date and a missing customer delivery date.

This record is flagged as a data quality issue. The original NULL values are preserved.