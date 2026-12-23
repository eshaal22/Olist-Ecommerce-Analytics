
<div align="center">

# 🛒 Olist E-Commerce Analytics

### Turning E-Commerce Data into Business Insights

An end-to-end data analytics project analyzing **99,441 Brazilian e-commerce orders** to uncover order trends, evaluate delivery performance, and identify operational insights using SQL Server and Python.

<br/>

<img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white"/>
<img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
<img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white"/>
<img src="https://img.shields.io/badge/Matplotlib-11557c?style=for-the-badge"/>
<img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white"/>

</div>

---

## 📌 Project Overview

This project explores the Brazilian Olist e-commerce dataset to understand order patterns and delivery operations.

The analysis focuses on:
- Order volume and monthly trends.
- Order status distribution.
- Delivery performance and delays.
- Order approval and carrier handover times.
- Yearly delivery performance comparison.

**Business Objective:** Identify delivery bottlenecks, understand operational performance, and turn raw order data into actionable business insights.

---

## 📊 Key Business Insights

<div align="center">

| Metric | Result |
|:---:|:---:|
| 📦 Total Orders | **99,441** |
| ✅ Delivered Orders | **96,478** |
| 📈 Delivery Success Rate | **97.02%** |
| 🚚 On-Time Delivery Rate | **91.89%** |
| ⏱️ Average Delivery Time | **12.50 Days** |
| ⚠️ Late Deliveries | **7,826 (8.11%)** |
| 🗓️ Peak Order Month | **November 2017** |
| ✔️ Average Approval Time | **0.52 Days** |

</div>

### 🔍 Key Findings

1. **Improving Delivery Performance:** Average delivery time decreased from 19.69 days in 2016 to 12.06 days in 2018.

2. **Late Deliveries:** 7,826 delivered orders arrived after their estimated delivery dates.

3. **Order Cancellations:** 625 orders were canceled, while 609 were marked unavailable.

4. **Peak Sales Activity:** November 2017 recorded the highest monthly order volume, with 7,544 orders.

5. **Delivery Operations:** Average carrier handover time was 3.22 days.

---

## 🛠️ Tools & Technologies

| Technology | Application |
|---|---|
| SQL Server | Data exploration, quality checks, cleaning, and business analysis |
| Python | Data processing and analysis |
| Pandas | Data manipulation and aggregation |
| Matplotlib | Business data visualization |
| Jupyter Notebook | Interactive analysis and chart generation |
| VS Code | Development environment |
| Git & GitHub | Version control and project documentation |

---

## 🔄 Project Workflow

**01. Data Exploration**

- Explored the Orders table structure.
- Reviewed column names and data types.
- Verified the total number of records.

**02. Data Quality Checks**

- Checked missing values.
- Identified duplicate order IDs.
- Audited timestamp inconsistencies.

**03. Data Cleaning**

- Created a cleaned table named `Orders_Clean`.
- Renamed timestamp columns.
- Preserved original data.
- Added a `timestamp_issue` flag to identify invalid carrier dates.

**04. SQL Business Analysis**

- Analyzed monthly order trends.
- Evaluated order statuses.
- Calculated delivery durations.
- Compared on-time and late deliveries.
- Evaluated yearly delivery performance.

**05. Data Visualization**

- Used Python, Pandas, and Matplotlib.
- Created five business-focused visualizations.
- Exported charts as high-resolution PNG files (300 DPI).

---

## 📈 Visualizations

The project includes five visualizations highlighting important business patterns.

| Visualization | Description |
|---|---|
| Monthly Order Trends | Order volume from 2016–2018 |
| Order Status Distribution | Breakdown of order statuses |
| On-Time vs. Late Deliveries | Delivery performance comparison |
| Average Delivery by Year | Yearly delivery time trends |
| Average Order Stage Times | Time spent across order processing stages |

---

## 📂 Repository Structure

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
└── README.md
```

---

## 🚀 How to Run the Project

### Prerequisites

- Microsoft SQL Server
- Python 3.x
- Jupyter Notebook or VS Code

### Step 1: SQL Analysis

1. Create a database named `Olist_Analytics`.
2. Import the Olist Orders dataset into a table named `Orders`.
3. Execute the SQL scripts in the following order:

```text
01_table_exploration.sql
02_orders_quality_checks.sql
03_data_cleaning.sql
04_business_analysis.sql
```

### Step 2: Python Visualizations

Install the required libraries:

```bash
pip install pandas matplotlib
```

Open `create_charts.ipynb` in Jupyter Notebook or VS Code and run all cells.

The generated charts will be saved in the `visualizations/` directory.

**Note:** The raw dataset is not included in this repository and must be obtained separately.

---

## 🎯 What I Learned

Through this project, I gained practical experience in:

- Writing SQL queries for business analysis.
- Performing data quality checks and cleaning.
- Working with real-world e-commerce datasets.
- Using Python and Pandas for data analysis.
- Creating meaningful business visualizations.
- Translating analytical findings into business insights.

---

## 👩‍💻 Author

**Eshaal Atif**

BS Computer Science Student

Interested in Data Analytics, Business Intelligence, and AI-powered data solutions.

---

<div align="center">

### 💜 Thanks for Visiting!

*Exploring data. Discovering patterns. Creating insights.*

</div>
