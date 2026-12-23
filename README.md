<div align="center">

# 🛒 Olist E-commerce Analytics

<p><strong>End-to-end data analytics project using SQL Server, Python, Pandas, and Matplotlib to analyze 99,441 e-commerce orders and evaluate delivery performance.</strong></p>

<p>
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white" alt="SQL Server" />
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" />
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white" alt="Pandas" />
  <img src="https://img.shields.io/badge/Matplotlib-11557c?style=for-the-badge" alt="Matplotlib" />
  <img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white" alt="Jupyter" />
</p>

</div>

---

## 📌 Key Business Insights

<table align="center" width="100%">
  <tr>
    <td align="center"><b>Total Orders</b><br/><h3>99,441</h3></td>
    <td align="center"><b>Delivered Orders</b><br/><h3>96,478 (97.02%)</h3></td>
    <td align="center"><b>On-Time Rate</b><br/><h3>91.89%</h3></td>
    <td align="center"><b>Avg Delivery Time</b><br/><h3>12.50 days</h3></td>
  </tr>
  <tr>
    <td align="center"><b>Peak Month</b><br/><h3>Nov 2017 (7,544)</h3></td>
    <td align="center"><b>Avg Approval Time</b><br/><h3>0.52 days</h3></td>
    <td align="center"><b>Carrier Handover</b><br/><h3>3.22 days</h3></td>
    <td align="center"><b>Late Deliveries</b><br/><h3>8.11% (7,826)</h3></td>
  </tr>
</table>

<p><b>Highlights:</b></p>
<ul>
  <li>Average delivery time decreased from <b>19.69 days (2016)</b> to <b>12.06 days (2018)</b>.</li>
  <li><b>625 orders</b> were canceled and <b>609 orders</b> were marked unavailable.</li>
  <li><b>7,826 delivered orders</b> arrived after their estimated delivery date.</li>
</ul>

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
| :--- | :--- |
| **SQL Server** | Data exploration, quality checks, cleaning, and business analysis |
| **Python & Pandas** | Data handling and aggregation |
| **Matplotlib** | Business visualizations (300 DPI PNGs) |
| **Jupyter Notebook** | Interactive Python chart generation |
| **VS Code** | Development environment |
| **Git & GitHub** | Version control and portfolio hosting |

---

## 📂 Project Structure

```text
Olist-Ecommerce-Analytics/
├── 02_SQL/
│   ├── 01_Data_Exploration/
│   │   └── 01_table_exploration.sql
│   ├── 02_Data_Quality/
│   │   └── 02_orders_quality_checks.sql
│   ├── 03_Data_Cleaning/
│   │   └── 03_data_cleaning.sql
│   └── 04_Business_Analysis/
│       └── 04_business_analysis.sql
├── 04_Documentation/
│   ├── business_insights.md
│   ├── data_dictionary.md
│   ├── data_quality_report.md
│   └── project_overview.md
├── visualizations/
│   ├── monthly_order_trends.png
│   ├── order_status_distribution.png
│   ├── on_time_vs_late.png
│   ├── average_delivery_by_year.png
│   └── average_order_stage_times.png
├── create_charts.ipynb
└── README.md
🔄 Workflow
Data Exploration: Reviewed Orders schema, column data types, and total row count (99,441).

Data Quality Checks: Audited nulls, duplicate order_id values, and missing/anomalous timestamps.

Data Cleaning: Created Orders_Clean, renamed timestamp columns, preserved raw values, and added a timestamp_issue flag for carrier dates occurring before purchase dates.

SQL Business Analysis: Evaluated monthly trends, 2017 orders, order status breakdown, approval/handover/delivery durations, on-time vs. late rates, and yearly delivery averages.

Visualization: Generated five business charts using Python, Pandas, and Matplotlib.

📊 Visualizations
Monthly Order Trends (2016–2018)
Order Status Distribution
On-Time vs. Late Deliveries
Average Delivery Time by Year
Average Order Stage Times
🚀 How to Run
1. SQL Analysis
Open SQL Server and create/select the Olist_Analytics database.

Import the Olist Orders dataset (obtained separately) into the Orders table.

Run the scripts in order:

01_table_exploration.sql

02_orders_quality_checks.sql

03_data_cleaning.sql

04_business_analysis.sql

2. Python Visualizations
Bash
pip install pandas matplotlib
Open create_charts.ipynb in VS Code or Jupyter Notebook and run all cells. Charts will export to the visualizations/ folder.

Note: The raw dataset is not included in this repository.

👩‍💻 Author
Eshaal Atif — BS Computer Science Student

Developed for learning and portfolio purposes using publicly available Brazilian Olist e-commerce data.

Ise seedha apni README.md mein paste karke Commit & Push kar do — GitHub pe clean card-style layout mein show hoga.
