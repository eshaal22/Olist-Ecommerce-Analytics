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