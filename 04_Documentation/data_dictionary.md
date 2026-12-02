# Data Dictionary

## Overview

This document describes the columns used in the Olist E-commerce Analytics project.

The project currently focuses on the `Orders` table and its working copy, `Orders_Clean`.

## Table 1: Orders

The `Orders` table contains the original order records from the Olist dataset.

| Column Name | Description |
|---|---|
| order_id | Unique identifier for each order. |
| customer_id | Identifier of the customer who placed the order. |
| order_status | Current status of the order. |
| order_purchase_timestamp | Date and time when the order was placed. |
| order_approved_at | Date and time when the order was approved. |
| order_delivered_carrier_date | Date and time when the order was handed over to the carrier. |
| order_delivered_customer_date | Date and time when the order was delivered to the customer. |
| order_estimated_delivery_date | Estimated delivery date provided for the order. |

## Table 2: Orders_Clean

`Orders_Clean` is a separate working copy created from the original `Orders` table.

Some column names were changed to make them easier to understand.

| Column Name | Description |
|---|---|
| order_id | Unique identifier for each order. |
| customer_id | Identifier of the customer who placed the order. |
| order_status | Current status of the order. |
| purchase_date | Date and time when the order was placed. |
| approval_date | Date and time when the order was approved. |
| carrier_delivery_timestamp | Date and time when the order was handed over to the carrier. |
| customer_delivery_timestamp | Date and time when the order was delivered to the customer. |
| estimated_delivery_timestamp | Estimated delivery date and time. |
| timestamp_issue | Identifies records where the carrier delivery timestamp is earlier than the purchase date. |

## Important Notes

- `Orders` is the original source table.
- `Orders_Clean` is used for cleaning and further analysis.
- The original order identifiers are retained.
- Missing timestamps are not automatically replaced with estimated values.
- `timestamp_issue` is used to flag suspicious records for investigation.