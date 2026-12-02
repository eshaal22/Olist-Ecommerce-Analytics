# Olist E-commerce Analytics

An end-to-end data analytics project using **SQL Server, Python, Pandas, and Matplotlib** to explore e-commerce order data, evaluate delivery performance, and identify business insights.

## Project Overview

This project analyzes the Brazilian Olist E-commerce dataset to understand order trends, order statuses, and delivery performance.

The project involves data exploration, data quality checks, data cleaning, SQL business analysis, and Python visualizations.

The main objective is to transform raw order data into meaningful business insights that can help understand e-commerce operations and delivery efficiency.

## Objectives

- Explore and understand the e-commerce dataset.
- Identify missing values and duplicate records.
- Clean and prepare data for analysis.
- Analyze order trends and order statuses using SQL.
- Evaluate delivery and order approval times.
- Compare on-time and late deliveries.
- Create business visualizations using Python.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| SQL Server | Data exploration, cleaning, and analysis |
| VS Code | SQL and Python development |
| Python | Data analysis and visualization |
| Pandas | Data handling |
| Matplotlib | Data visualization |
| Jupyter Notebook | Interactive Python analysis |
| Git & GitHub | Version control and project hosting |

## Dataset

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

The project uses the Orders dataset, which contains order information such as:

- Order ID
- Customer ID
- Order Status
- Purchase Timestamp
- Approval Timestamp
- Carrier Delivery Date
- Customer Delivery Date
- Estimated Delivery Date

**Total Orders Analyzed:** 99,441

## Project Structure

```text
Olist-Ecommerce-Analytics/
│
├── 02_SQL/
│   ├── 01_Data_Exploration/
│   │   └── 01_table_exploration.sql
│   │
│   ├── 02_Data_Quality/
│   │   └── 02_orders_quality_checks.sql
│   │
│   ├── 03_Data_Cleaning/
│   │   └── 03_data_cleaning.sql
│   │
│   └── 04_Business_Analysis/
│       └── 04_business_analysis.sql
│
├── 04_Documentation/
│   ├── business_insights.md
│   ├── data_dictionary.md
│   ├── data_quality_report.md
│   └── project_overview.md
│
├── visualizations/
│   ├── monthly_order_trends.png
│   ├── order_status_distribution.png
│   ├── on_time_vs_late.png
│   ├── average_delivery_by_year.png
│   └── average_order_stage_times.png
│
├── create_charts.ipynb
│
└── README.md
```

## Data Analysis Process

### 1. Data Exploration
- Explored the Orders table.
- Reviewed column names and data types.
- Checked the total number of records.

### 2. Data Quality Checks
- Checked missing values.
- Checked duplicate order IDs.
- Identified unusual timestamp records.
- Investigated missing delivery and approval timestamps.

### 3. Data Cleaning
- Created a separate working table named `Orders_Clean`.
- Renamed timestamp columns for better readability.
- Added a `timestamp_issue` column to flag records where carrier delivery timestamps occurred before purchase timestamps.
- Preserved original timestamp values rather than making unsupported corrections.

### 4. Business Analysis
Performed SQL analysis to investigate:

1. Monthly order trends.
2. Average delivery time.
3. Order status distribution.
4. Orders placed in 2017.
5. Late deliveries.
6. Average order approval time.
7. Average carrier handover time.
8. Delivered vs. not delivered orders.
9. On-time vs. late delivery performance.
10. Average delivery time by year.

### 5. Data Visualization

Created five visualizations using Python, Pandas, and Matplotlib.

#### Monthly Order Trends
Shows monthly order volume from 2016 to 2018.

![Monthly Order Trends](visualizations/monthly_order_trends.png)

#### Order Status Distribution
Compares the number of orders across different statuses.

![Order Status Distribution](visualizations/order_status_distribution.png)

#### On-Time vs. Late Deliveries
Compares orders delivered on time with orders delivered late.

![On-Time vs Late](visualizations/on_time_vs_late.png)

#### Average Delivery Time by Year
Shows changes in average delivery time across the available years.

![Average Delivery by Year](visualizations/average_delivery_by_year.png)

#### Average Order Stage Times
Compares average time from purchase to approval, carrier handover, and customer delivery.

![Average Order Stage Times](visualizations/average_order_stage_times.png)

## Key Business Insights

| Analysis | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivery Rate | 97.02% |
| Highest Order Month | November 2017 |
| Orders in November 2017 | 7,544 |
| Average Delivery Time | 12.50 days |
| Average Approval Time | 0.52 days |
| Average Carrier Handover Time | 3.22 days |
| On-Time Delivery Rate | 91.89% |
| Late Delivery Rate | 8.11% |

### Additional Findings

- 7,826 delivered orders had customer delivery timestamps later than their estimated delivery dates.
- Average delivery time decreased from 19.69 days in 2016 to 12.06 days in 2018.
- 625 orders were canceled.
- 609 orders were marked unavailable.

## Conclusion

The analysis shows that approximately 97% of orders were delivered successfully. Most orders with available delivery comparisons were delivered on time.

The results also highlight opportunities to improve delivery performance and monitor canceled and unavailable orders.

This project demonstrates the use of SQL for data exploration and business analysis, along with Python for data visualization.

## How to Run the Project

### Requirements

- SQL Server
- Visual Studio Code
- Python 3
- Jupyter Notebook

### Python Libraries

Install the required libraries:

```bash
pip install pandas matplotlib
```

### Run the Visualization Notebook

1. Clone or download this repository.
2. Open the project folder in VS Code.
3. Open `Olist_Data_Visualization.ipynb`.
4. Run all notebook cells.
5. The five charts will be saved in the `visualizations` folder.

### SQL Analysis

1. Open SQL Server.
2. Create or select the `Olist_Analytics` database.
3. Import the Olist Orders dataset into the `Orders` table.
4. Run the SQL scripts in the following order:
   - Data Exploration
   - Data Quality
   - Data Cleaning
   - Business Analysis

**Note:** The dataset is not included in this repository. Obtain the original dataset separately and configure your SQL Server database before running the SQL scripts.

## Author

**Eshaal Atif**

BS Computer Science Student

GitHub: [eshaal22](https://github.com/eshaal22)

---

*This project was developed for learning and portfolio purposes using publicly available e-commerce data.*