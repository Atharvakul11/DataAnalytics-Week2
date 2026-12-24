<div align="center">

# Retail Sales Analytics
### Excel · MySQL · Power BI

**WeIntern Data Analytics Internship — Week 2**

![Excel](https://img.shields.io/badge/Excel-Data%20Preparation-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Business%20Analysis-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Interactive%20Dashboard-EAB308?style=for-the-badge&logo=powerbi&logoColor=142C43)

![Records](https://img.shields.io/badge/Records-1%2C000-247D83)
![SQL Queries](https://img.shields.io/badge/SQL%20Queries-23-315E9D)
![DAX Measures](https://img.shields.io/badge/DAX%20Measures-10-16324F)
![Period](https://img.shields.io/badge/Period-2023--2024-64748B)

**Atharva Amardeep Kulkarni** · MCA · Sri Balaji University

[Dashboard](#power-bi-dashboard) · [Excel analysis](#project-1--excel) · [SQL analysis](#project-2--mysql) · [Business insights](#business-insights) · [Run locally](#how-to-explore-the-project)

</div>

---

## Power BI Dashboard

![Final interactive retail sales dashboard built in Power BI Desktop](04_PowerBI_Dashboard/Final_PowerBI_Dashboard.png)

> Final native Power BI dashboard: five KPI cards, five analytical visuals and three interactive slicers. Download the PBIX file to explore the filters in Power BI Desktop.

**[Download the Power BI report](04_PowerBI_Dashboard/Retail_Sales_Final.pbix)** · [Offline interactive HTML preview](04_PowerBI_Dashboard/Dashboard_Preview.html) · [All DAX measures](04_PowerBI_Dashboard/DAX_Measures.txt)

## Executive KPI Snapshot

| **955,613.76** | **214,946.97** | **4,769** | **1,000** | **955.61** |
|:---:|:---:|:---:|:---:|:---:|
| Total Sales | Total Profit | Units Sold | Transactions | Avg. Transaction Sales |

| Additional performance indicator | Verified result |
|---|---:|
| Total cost | 740,666.79 |
| Overall profit margin | 22.49% |
| Unique customers | 576 |
| Profitable transactions | 928 (92.8%) |
| Loss-making transactions | 72 (7.2%) |

*Monetary figures are reported in the original dataset units; no currency assumption is made.*

---

## Project Overview

This end-to-end internship project transforms raw retail order data into validated, actionable business insights. Excel supports cleaning and statistical analysis, MySQL provides structured business queries, and Power BI presents an interactive report for exploring sales and profitability.

### Business objectives

- Validate retail transaction data and prepare a reliable analytical dataset.
- Measure revenue, costs, profit, product demand and average order value.
- Compare categories, regions and products.
- Track monthly trends and identify possible business improvement opportunities.

### Workflow

```mermaid
flowchart LR
    A[Raw dataset] --> B[Excel cleaning]
    B --> C[Final dataset]
    C --> D[Excel statistics]
    C --> E[MySQL queries]
    C --> F[Power BI model]
    F --> G[DAX and visuals]
    D --> H[Business insights]
    E --> H
    G --> H
```

## Dataset

| Attribute | Details |
|---|---|
| Dataset | Retail sales order transactions |
| Size | 1,000 records |
| Original fields | 19 |
| Cleaned analytical fields | 15 |
| Date range | 4 Jan 2023 – 31 Dec 2024 |
| Categories | Furniture, Office Supplies, Technology |
| Regions | Northeast, Midwest, South, West |
| Unique order IDs | 1,000 |

[Dataset source](01_Dataset/Dataset_Source.txt) · [Raw CSV](01_Dataset/Raw_Dataset.csv) · [Final CSV](01_Dataset/Final_Dataset.csv) · [Final Excel dataset](01_Dataset/Final_Dataset.xlsx)

<details>
<summary><strong>Final dataset columns (15)</strong></summary>

| Column | Meaning |
|---|---|
| order_id | Unique order identifier |
| order_date | Transaction date |
| customer_id | Customer identifier |
| customer_name | Customer name |
| region | Sales territory |
| category | Product category |
| product_name | Product description |
| quantity | Units sold |
| unit_price | Selling price per unit |
| discount | Discount rate |
| sales | Recorded sales revenue |
| cost | Recorded total cost |
| unit_cost | Cost per unit |
| profit | Sales minus cost |
| profit_margin | Transaction profit divided by sales |

</details>

---

## Project 1 — Excel

### Data cleaning and statistical analysis

![Excel analysis visual summary with data quality cards, transaction distributions and descriptive statistics](assets/Excel_Analysis_Overview.png)

*Visual summary independently generated from the final CSV to illustrate the Excel analysis results; not an Excel screenshot.*

- Examined source structure, column meanings and data types.
- Checked missing values, unique order IDs, consistency and numeric fields.
- Prepared the cleaned worksheets and selected the 15 analytical fields.
- Reviewed descriptive statistics and profitability; exported the final dataset for SQL and Power BI.

| Data quality check | Result |
|---|---:|
| Retained records | 1,000 |
| Missing cells in final data | 0 |
| Duplicate order IDs | 0 |
| Sales-cost-profit mismatches | 0 |

### Descriptive statistics — transaction sales

| Statistic | Value |
|---|---:|
| Mean | 955.61 |
| Median | 210.14 |
| Minimum | 2.41 |
| Maximum | 29,482.18 |
| Sample standard deviation | 2,359.34 |

Mean sales substantially exceed the median, indicating a right-skewed distribution of transaction values.

**Outputs:** [Cleaned Excel workbook](02_Excel_Analysis/Cleaned_Dataset.xlsx) · [Statistical analysis workbook](02_Excel_Analysis/Statistical_Analysis.xlsx)

---

## Project 2 — MySQL

### Retail sales business analysis

![SQL analysis output summary including monthly sales and profit, regional sales, category revenue and top products](assets/SQL_Analysis_Overview.png)

*Visual summary generated from the verified retail dataset and SQL monthly export; not a MySQL Workbench screenshot.*

The 23 numbered SQL queries cover record inspection, filtering, sorting, descriptive aggregates, category performance, regional sales, product demand and monthly trends.

| Query range | Analysis |
|---|---|
| 1–8 | Select, distinct values, filtering and sorting |
| 9–14 | Transaction counts and descriptive sales metrics |
| 15–20 | Category, region, product and profitability analysis |
| 21–23 | Category margin, regional average transaction sales and monthly trends |

```sql
SELECT category,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;
```

**Outputs:** [23 SQL queries and supporting checks](03_SQL_Analysis/Retail_Sales_Queries.sql) · [24-month SQL export](03_SQL_Analysis/Monthly_Sales_Profit_Trends.csv)

### Category sales and profitability

| Category | Sales | Profit | Share of sales |
|---|---:|---:|---:|
| Technology | 639,512.88 | 142,759.37 | 66.92% |
| Furniture | 235,721.48 | 50,497.27 | 24.67% |
| Office Supplies | 80,379.40 | 21,690.33 | 8.41% |
| **Total** | **955,613.76** | **214,946.97** | **100%** |

### Region comparison

| Region | Transactions | Sales | Profit |
|---|---:|---:|---:|
| South | 281 | 299,380.41 | 67,366.80 |
| Midwest | 229 | 234,801.89 | 54,323.19 |
| West | 258 | 217,262.68 | 44,766.41 |
| Northeast | 232 | 204,168.78 | 48,490.57 |

### Top five products by revenue

| Rank | Product | Sales | Profit |
|---:|---|---:|---:|
| 1 | Desktop Copier | 203,637.64 | 34,340.80 |
| 2 | Workgroup Copier | 115,977.27 | 24,284.55 |
| 3 | Smartphone 128GB | 72,037.42 | 9,719.08 |
| 4 | Cordless Phone Set | 47,477.17 | 14,305.57 |
| 5 | Label Printer | 45,076.73 | 8,742.23 |

<details>
<summary><strong>View all 24 months of sales, profit, transactions and units</strong></summary>

| Month | Transactions | Sales | Profit | Units |
|---|---:|---:|---:|---:|
| 2023-01 | 42 | 44,112.94 | 9,442.26 | 216 |
| 2023-02 | 40 | 69,236.92 | 14,326.45 | 197 |
| 2023-03 | 51 | 39,792.69 | 8,056.76 | 240 |
| 2023-04 | 45 | 34,209.84 | 7,846.92 | 211 |
| 2023-05 | 43 | 52,406.12 | 8,026.18 | 201 |
| 2023-06 | 44 | 52,583.62 | 11,698.99 | 227 |
| 2023-07 | 45 | 40,758.53 | 11,522.77 | 168 |
| 2023-08 | 43 | 45,689.33 | 13,714.30 | 184 |
| 2023-09 | 36 | 39,104.95 | 9,130.14 | 158 |
| 2023-10 | 39 | 35,658.20 | 4,861.09 | 180 |
| 2023-11 | 48 | 38,642.17 | 7,526.95 | 222 |
| 2023-12 | 37 | 34,084.03 | 7,860.05 | 170 |
| 2024-01 | 47 | 26,366.14 | 7,579.52 | 223 |
| 2024-02 | 27 | 29,322.17 | 7,922.08 | 160 |
| 2024-03 | 53 | 66,306.68 | 15,150.01 | 284 |
| 2024-04 | 45 | 37,334.21 | 4,644.98 | 227 |
| 2024-05 | 39 | 29,706.26 | 6,392.53 | 204 |
| 2024-06 | 36 | 17,953.87 | 5,091.21 | 154 |
| 2024-07 | 42 | 40,330.93 | 9,726.68 | 194 |
| 2024-08 | 40 | 37,906.14 | 9,381.27 | 207 |
| 2024-09 | 44 | 51,728.41 | 14,906.82 | 206 |
| 2024-10 | 33 | 26,125.41 | 6,230.18 | 158 |
| 2024-11 | 38 | 27,640.26 | 4,682.92 | 180 |
| 2024-12 | 43 | 38,613.94 | 9,225.91 | 198 |

</details>

---

## Project 3 — Power BI

The native report combines the cleaned data with a semantic model, ten DAX measures and interactive visuals. The original 15 columns are supplemented by a derived `sales_month` field.

| Visual | Analytical purpose |
|---|---|
| Five cards | Sales, profit, quantity, transaction count and average sales |
| Category column chart | Revenue across product categories |
| Region bar chart | Regional revenue comparison |
| Donut chart | Category share of total sales |
| Monthly line chart | Sales trends throughout 2023 and 2024 |
| Product table | Sales and profit by product |

**Slicers:** Category · Region · Order date range

### DAX calculations

| Measure | Definition |
|---|---|
| Total Sales | SUM of sales |
| Total Profit | SUM of profit |
| Total Quantity Sold | SUM of quantity |
| Total Transactions | COUNTROWS |
| Average Transaction Sales | Sales / transactions |
| Total Cost | SUM of cost |
| Overall Profit Margin | Profit / sales |
| Total Customers | DISTINCTCOUNT of customer ID |
| Profitable Transactions | Count where profit > 0 |
| Loss Making Transactions | Count where profit < 0 |

```dax
Total Sales = SUM(Retail_Sales[sales])

Total Profit = SUM(Retail_Sales[profit])

Overall Profit Margin = DIVIDE([Total Profit], [Total Sales], 0)
```

[Power BI report](04_PowerBI_Dashboard/Retail_Sales_Final.pbix) · [Dashboard screenshot](04_PowerBI_Dashboard/Final_PowerBI_Dashboard.png) · [DAX file](04_PowerBI_Dashboard/DAX_Measures.txt) · [Theme](04_PowerBI_Dashboard/Retail_Theme.json)

---

## Business Insights

| Finding | Evidence |
|---|---|
| Technology drives most revenue | 66.92% of total sales |
| South is the strongest region by sales and profit | Sales 299,380.41; profit 67,366.80 |
| Desktop Copier leads product sales and profit | Sales 203,637.64; profit 34,340.80 |
| Office Supplies leads category profit margin | 26.98% (profit divided by sales) |
| Most transactions are profitable | 928 positive-profit and 72 negative-profit orders |
| Sales weakened in 2024 | 18.42% decline versus 2023 |

| Year | Sales | Profit |
|---|---:|---:|
| 2023 | 526,279.34 | 114,012.86 |
| 2024 | 429,334.42 | 100,934.11 |

**Peak month:** February 2023 — 69,236.92 sales.  
**Weakest month:** June 2024 — 17,953.87 sales.

### Business recommendations

1. Monitor availability and stock planning for high-revenue technology products.
2. Investigate the year-over-year decline, including product mix and regional differences.
3. Review costs and discounts for the 72 loss-making orders.
4. Examine the high profit margin of Office Supplies in conjunction with its lower revenue.
5. Track monthly performance and validate potential seasonal patterns using additional years of data before planning promotions.

---

## Validation and reproducibility

- Final CSV: 1,000 records and 15 fields, no missing cells and no duplicate order IDs.
- All recorded sales less costs reconcile to profit at cent precision.
- All 24 rows in the SQL monthly export reconcile to independent CSV calculations.
- Five unfiltered Power BI KPI cards matched the verified totals in Desktop.
- The dashboard was saved by the project author as a native PBIX file.
- The accompanying validation report records the original pre-Desktop verification stage.

[Verified metrics](04_PowerBI_Dashboard/Validated_Metrics.json) · [Original validation report](04_PowerBI_Dashboard/Validation_Report.txt)

## How to explore the project

**Excel:** Open the cleaned and statistical workbooks in `02_Excel_Analysis`.

**MySQL:** Start MySQL Server and open MySQL Workbench. First run:

```sql
CREATE DATABASE IF NOT EXISTS retail_sales_db;
USE retail_sales_db;
```

Use the CREATE TABLE statement from the SQL script, import `01_Dataset/Final_Dataset.csv` into `retail_sales`, then run the validation and analysis queries in order.

**Power BI:** Open `04_PowerBI_Dashboard/Retail_Sales_Final.pbix` in Power BI Desktop. Review the full dataset totals, then select category, region or a date range to explore subsets. Clear slicers to restore the default view.

**Offline preview:** Download the HTML file and open in a browser. It is a separate interactive implementation, not a native Power BI report.

## Repository structure

```text
DataAnalytics-Week2/
├── 01_Dataset/
│   ├── Dataset_Source.txt
│   ├── Raw_Dataset.csv
│   ├── Final_Dataset.csv
│   └── Final_Dataset.xlsx
├── 02_Excel_Analysis/
│   ├── Raw_Dataset.csv
│   ├── Cleaned_Dataset.xlsx
│   └── Statistical_Analysis.xlsx
├── 03_SQL_Analysis/
│   ├── Retail_Sales_Queries.sql
│   └── Monthly_Sales_Profit_Trends.csv
├── 04_PowerBI_Dashboard/
│   ├── Retail_Sales_Final.pbix
│   ├── Final_PowerBI_Dashboard.png
│   ├── DAX_Measures.txt
│   ├── Retail_Theme.json
│   ├── Dashboard_Preview.html
│   ├── Validated_Metrics.json
│   └── Validation_Report.txt
├── assets/
│   ├── Excel_Analysis_Overview.png
│   └── SQL_Analysis_Overview.png
├── README.md
└── .gitignore
```

## Skills and learning outcomes

Data cleaning • Descriptive statistics • SQL aggregation • Database management • Power Query • DAX • KPI design • Dashboard visualization • Business analysis • Version control

## Data use

This is an educational analysis. Consult the dataset source for attribution and redistribution terms. Remove or anonymize personal data and confirm publication permission before distributing datasets, workbooks, or embedded Power BI models publicly.

---

<div align="center">

**Developed by Atharva Amardeep Kulkarni**  
MCA · Sri Balaji University  
WeIntern Pvt. Ltd. · Week 2 Data Analytics Internship

</div>
