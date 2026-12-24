# Retail Sales, Profitability & Discount Analysis

## Project Overview

This is an end-to-end Data Analytics project focused on analyzing retail sales, profitability, customer purchasing behavior, product performance, and shipping efficiency using the Sample Superstore dataset.

The project uses Python for data inspection and preparation, SQL Server for business analysis, and Power BI to develop an interactive dashboard.

The primary objective is to identify business trends, investigate profitability challenges, and provide actionable insights to support data-driven business decisions.

## Business Objectives

- Analyze overall sales and profit performance.
- Identify high-performing and loss-making product categories and sub-categories.
- Compare sales and profitability across different regions.
- Understand customer segments and purchasing behavior.
- Evaluate shipping performance across different shipping modes.
- Analyze the relationship between discount levels and profitability.

## Dataset Information

- **Dataset:** Sample Superstore
- **Original Records:** 9,994
- **Cleaned Records:** 9,993
- **Columns:** 22
- **Original Format:** Excel
- **Cleaned Format:** CSV

### Data Preparation

The dataset was inspected and cleaned using Python and Pandas.

Key activities:
- Inspected dataset structure, data types, and missing values.
- Identified and removed one duplicate record.
- Retained 11 missing Postal Code values without making assumptions.
- Converted date columns into appropriate date formats.
- Created a new `Shipping_Days` column by calculating the difference between Ship Date and Order Date.
- Prepared the cleaned dataset for SQL analysis and Power BI reporting.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection and preparation |
| Pandas | Data cleaning and manipulation |
| NumPy | Numerical operations |
| SQL Server | Business analysis and querying |
| SSMS | SQL query execution |
| Power BI | Interactive dashboards |
| DAX | KPI calculations and measures |

## Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Sales | $2.30M |
| Total Profit | $286.41K |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Profit Margin | 12.47% |
| Total Quantity Sold | 37,871 |
| Average Shipping Days | 3.96 |
| Loss-Making Records | 1,870 |

## Key Business Insights

### 1. Regional Performance

- West generated the highest sales of approximately $725.46K.
- West also recorded the highest profit of approximately $108.42K.
- Central had the lowest regional profit margin at 7.92%.
- West achieved the highest regional profit margin at 14.94%.

### 2. Category Performance

- Technology generated the highest sales of approximately $836.15K.
- Technology recorded a profit margin of 17.40%.
- Office Supplies achieved a profit margin of 17.04%.
- Furniture had a significantly lower profit margin of 2.49%.

### 3. Sub-Category Profitability

The following sub-categories recorded negative profits:

| Sub-Category | Profit |
|---|---:|
| Tables | -$17,725.48 |
| Bookcases | -$3,472.56 |
| Supplies | -$1,189.10 |

Tables recorded the highest loss among these sub-categories.

### 4. Customer Segment Analysis

- Consumer generated the highest sales of approximately $1.16M.
- Consumer contributed 46.83% of total profit.
- Corporate achieved a profit margin of 13.03%.
- Home Office achieved the highest segment profit margin at 14.05%.

### 5. Shipping Performance

Average shipping days by shipping mode:

| Shipping Mode | Average Shipping Days |
|---|---:|
| Standard Class | 5.01 |
| Second Class | 3.24 |
| First Class | 2.18 |
| Same Day | 0.04 |

Standard Class had the longest average shipping duration, while Same Day had the shortest.

### 6. Customer Purchasing Behavior

- 793 unique customers were identified.
- 781 customers placed more than one order.
- 12 customers placed only one order.
- 1,022 orders recorded a net loss.

### 7. Discount & Profitability Analysis

Higher discount levels were associated with lower profit margins in several discount groups.

Examples:
- 0% discount recorded a profit margin of 29.51%.
- 30% discount recorded a negative profit margin of -10.06%.
- 50% discount recorded a negative profit margin of -34.80%.

These findings indicate an association between discount levels and profitability, not proof that discounts alone caused the losses.

## Power BI Dashboard

The interactive Power BI report contains three pages with KPI cards, charts, and interactive slicers.

### 1. Executive Overview

Provides an overview of business performance through:
- Total Sales, Total Profit, Orders, and Customers KPIs.
- Monthly Sales Trend.
- Sales Performance by Region.
- Profit Performance by Region.
- Sales Performance by Category.

![Executive Overview](visuals/executive_overview.png)

### 2. Product Profitability Analysis

Focuses on product and sub-category performance through:
- Sales Performance by Sub-Category.
- Profitability Analysis by Sub-Category.
- Top 10 Products by Sales.
- Bottom 10 Products by Profit.

![Product Profitability](visuals/product_profitability.png)

### 3. Customer & Shipping Analysis

Analyzes customer behavior and shipping efficiency through:
- Sales Performance by Customer Segment.
- Profit Contribution by Customer Segment.
- Top 10 Customers by Sales.
- Customers with Most Orders (Ties Included).
- Sales Performance by Shipping Mode.
- Average Days to Ship by Shipping Mode.

![Customer & Shipping Analysis](visuals/customer_shipping_analysis.png)

## Business Recommendations

Based on the analysis:

- Review pricing and discount strategies for loss-making products.
- Investigate profitability challenges in the Furniture category.
- Evaluate the performance of Tables and Bookcases.
- Study the successful profitability practices observed in the West region.
- Focus on improving profitability in the Central region.
- Develop customer retention strategies using segment and purchasing behavior insights.
- Monitor shipping performance to improve delivery efficiency.

## Project Structure

```text
Retail-Sales-Profitability-Analysis/
│
├── README.md
│
├── notebooks/
│   └── 01_dataset_inspection.ipynb
│
├── sql/
│   └── Retail_Sales_Analysis.sql
│
├── powerbi/
│   └── Retail_Sales_Profitability_Analysis.pbix
│
└── visuals/
    ├── executive_overview.png
    ├── product_profitability.png
    └── customer_shipping_analysis.png
```

## Dataset Availability

- **Dataset:** Sample Superstore
- **Original File:** `Sample_Superstore_Raw.xls`
- **Source:** Tableau Sample Superstore Dataset
- **Dataset Usage:** Used for educational and analytical purposes.

The original and cleaned datasets are not included in this repository.
## Project Status

- Data inspection and cleaning: Completed
- SQL analysis: Completed
- Power BI dashboard: Completed
- GitHub documentation and upload: Completed

## Author

**Gonipati Jims**

Aspiring Data Analyst

GitHub: [jims020](https://github.com/jims020)
