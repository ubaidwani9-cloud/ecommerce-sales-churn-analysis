# 📊 E-Commerce Sales & Customer Churn Analysis

An end-to-end data analytics project analyzing 12 months of e-commerce transaction data to uncover revenue drivers and the root causes of customer churn — built using **Python, Microsoft SQL Server, Power BI, and Excel**.

---

## 🎯 Project Objective

To identify:
- Where revenue is concentrated (region, category, time period)
- Why customers are churning, and which segments are most at risk
- Actionable business recommendations to reduce churn and diversify revenue

---

## 🛠️ Tools & Technologies Used

| Tool | Purpose |
|---|---|
| **Python** (pandas, matplotlib) | Data cleaning, exploratory data analysis (EDA), visualization |
| **Microsoft SQL Server / SSMS 19** | Data storage, SQL querying, cohort & aggregation analysis |
| **Power BI** | Interactive dashboard, DAX measures, data modeling |
| **Microsoft Excel** | Pivot-style summaries, formula-driven reporting for stakeholders |
| **Jupyter Notebook** | Python development environment, connected live to SQL Server via `pyodbc`/`SQLAlchemy` |

---

## 📁 Repository Structure

```
ecommerce-churn-analysis/
│
├── data/
│   └── ecommerce_sales_churn.csv        # Raw dataset (3,065 orders, 600 customers)
│
├── python/
│   └── python_eda_script.py             # EDA, churn analysis, chart generation
│
├── sql/
│   └── analysis_queries.sql             # Schema + 10 business queries (SQL Server compatible)
│
├── powerbi/
│   └── Ecommerce_Churn_Dashboard.pbix   # Interactive Power BI dashboard
│
├── excel/
│   └── ecommerce_analysis_workbook.xlsx # Formula-driven summary workbook with charts
│
├── report/
│   └── ecommerce_churn_analysis_report.docx  # Final business report with insights & recommendations
│
└── README.md
```

---

## 📦 Dataset

**File:** `ecommerce_sales_churn.csv`
**Period:** July 2024 – June 2025 (12 months)
**Size:** 3,065 orders across 600 unique customers

| Column | Description |
|---|---|
| `OrderID` | Unique order identifier |
| `CustomerID` | Unique customer identifier |
| `OrderDate` | Date of order (YYYY-MM-DD) |
| `Region` | North / South / East / West |
| `ProductCategory` | Electronics / Clothing / Home & Kitchen / Books / Beauty |
| `Quantity` | Units purchased |
| `UnitPrice` | Price per unit (₹) |
| `OrderValue` | Total order value (₹) |
| `CustomerTenureMonths` | Months since customer's first purchase |
| `AgeGroup` | Customer age bracket |
| `PaymentMethod` | Credit Card / Debit Card / UPI-Wallet / Cash on Delivery |
| `Churned` | Yes / No — whether the customer has churned |

---

## 🚀 How to Run This Project

### 1. Python (EDA)
```bash
pip install pandas matplotlib
python python/python_eda_script.py
```
Generates summary statistics and 4 charts (revenue by region/category, monthly trend, churn by region/tenure).

### 2. SQL Server
1. Open **SSMS 19** → create a database (e.g., `EcommerceAnalysis`)
2. Right-click database → **Tasks → Import Data** → import `ecommerce_sales_churn.csv`
3. Open `sql/analysis_queries.sql` in a new query window and execute

### 3. Connect Jupyter to SQL Server
```python
import pyodbc, pandas as pd
conn = pyodbc.connect(
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=YOUR_SERVER_NAME;'
    'DATABASE=EcommerceAnalysis;'
    'Trusted_Connection=yes;'
)
df = pd.read_sql("SELECT * FROM orders", conn)
```

### 4. Power BI
1. Open `powerbi/Ecommerce_Churn_Dashboard.pbix` in **Power BI Desktop**
2. If prompted, update the data source path to point to your local copy of the CSV
3. Refresh (Home → Refresh)

### 5. Excel
Open `excel/ecommerce_analysis_workbook.xlsx` — all summary tables use live `SUMIF`/`COUNTIF` formulas referencing the raw data tab, so they recalculate automatically if data changes.

---

## 🔍 Key Insights

- **Overall churn rate: 19.5%** — concentrated in South (23.5%) and West (22.6%) regions, a 7-point gap versus North/East
- **First-year customers are highest risk**: 24.2% churn in months 0–6, staying elevated through months 12–24, before dropping to 14.0% after 24 months
- **Electronics drives 62.3% of total revenue** — a category concentration risk
- **October (festive season) revenue spiked 39.7% MoM** — the single largest month-over-month swing in the period
- **Revenue historically lost to churned customers: ₹20,56,928 (7.2% of total)**

Full analysis and business recommendations are documented in `report/ecommerce_churn_analysis_report.docx`.

---

## 💡 Business Recommendations (Summary)

1. Investigate and fix the South/West retention gap with a targeted regional pilot
2. Redesign the 0–12 month customer journey with proactive retention touchpoints
3. Reduce dependency on Electronics by cross-selling other categories
4. Scale inventory/delivery capacity ahead of the Oct–Nov festive peak

---

## 📸 Dashboard Preview

*(Add a screenshot of your Power BI dashboard here once published — e.g., `powerbi/dashboard_preview.png`)*

```markdown
![Dashboard Preview](powerbi/dashboard_preview.png)
```

---

## 👤 Author

*(Add your name, LinkedIn, and portfolio link here)*

---

## 📄 License

This project uses a synthetic dataset created for educational/portfolio purposes. Free to use and adapt.
