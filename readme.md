\# Retail Sales, Profitability \& Discount Analysis



\## Project Overview

An end-to-end data analytics project using the Sample Superstore dataset to analyze retail sales performance, profitability, customer purchasing behavior, and shipping efficiency.



The project uses Python, SQL Server, Excel, and Power BI to transform raw sales data into meaningful business insights and interactive dashboards.



\## Business Objectives

\- Analyze overall sales and profit performance.

\- Identify high-performing and loss-making product categories.

\- Compare sales and profitability across regions.

\- Understand customer purchasing patterns.

\- Evaluate shipping performance across shipping modes.

\- Explore the relationship between discount levels and profitability.



\## Dataset Information

\- \*\*Source:\*\* Sample Superstore dataset

\- \*\*Original records:\*\* 9,994

\- \*\*Cleaned records:\*\* 9,993

\- \*\*Columns:\*\* 22

\- \*\*Additional feature:\*\* Shipping Days



One duplicate record was removed. Eleven missing Postal Code values were preserved.



\## Tools \& Technologies

\- \*\*Python:\*\* Data cleaning and exploratory data analysis

\- \*\*Pandas, NumPy:\*\* Data manipulation and analysis

\- \*\*SQL Server \& SSMS:\*\* SQL-based data analysis

\- \*\*Excel \& Power Query:\*\* Data preparation

\- \*\*Power BI:\*\* Data modeling, DAX measures, and interactive dashboards



\## Data Cleaning \& Preparation

\- Removed one duplicate record.

\- Handled missing Postal Code values without inventing replacements.

\- Corrected data types.

\- Created a Shipping Days column using the difference between Ship Date and Order Date.

\- Prepared the cleaned dataset for SQL Server and Power BI analysis.



\## Key Business Insights



\### Overall Performance

\- Total Sales: \*\*$2.30 Million\*\*

\- Total Profit: \*\*$286.4K\*\*

\- Total Orders: \*\*5,009\*\*

\- Total Customers: \*\*793\*\*

\- Profit Margin: \*\*12.47%\*\*

\- Average Order Value: \*\*$458.56\*\*

\- Average Shipping Time: \*\*3.96 days\*\*



\### Regional Performance

\- West recorded the highest sales and profit.

\- Central had the lowest regional profit margin at \*\*7.92%\*\*.

\- West achieved the highest regional profit margin at \*\*14.94%\*\*.



\### Category \& Product Profitability

\- Technology achieved a profit margin of \*\*17.40%\*\*.

\- Office Supplies achieved a profit margin of \*\*17.04%\*\*.

\- Furniture had a significantly lower profit margin of \*\*2.49%\*\*.

\- Tables, Bookcases, and Supplies were loss-making sub-categories.



\### Customer Segment Analysis

\- Consumer generated the highest sales and profit contribution.

\- Home Office recorded the highest segment profit margin at \*\*14.05%\*\*.

\- 781 customers placed more than one order.



\### Shipping Analysis

Average shipping days by shipping mode:

\- Standard Class: \*\*5.01 days\*\*

\- Second Class: \*\*3.24 days\*\*

\- First Class: \*\*2.18 days\*\*

\- Same Day: \*\*0.04 days\*\*



\### Discount \& Profitability

The analysis identified an association between higher discount levels and weaker profit margins in several discount groups. This indicates areas that may require further pricing and discount-policy review. The observed association does not establish causation.



\## Power BI Dashboard



\### Page 1 — Executive Overview

\- Sales and profit KPIs

\- Monthly sales trend

\- Regional sales performance

\- Regional profit performance

\- Category sales performance



\### Page 2 — Product Profitability Analysis

\- Sales by sub-category

\- Profitability by sub-category

\- Top 10 products by sales

\- Bottom 10 products by profit



\### Page 3 — Customer \& Shipping Analysis

\- Sales by customer segment

\- Profit contribution by customer segment

\- Top 10 customers by sales

\- Customer order frequency

\- Sales by shipping mode

\- Average shipping days by shipping mode



Interactive slicers support analysis across the report pages.



\## Business Recommendations

1\. Review discount strategies for products and discount groups associated with weak profitability.

2\. Investigate loss-making sub-categories, especially Tables and Bookcases.

3\. Review Furniture pricing and cost structures to improve its low profit margin.

4\. Study Central region performance to identify opportunities for improving profitability.

5\. Encourage repeat purchases through customer retention strategies.

6\. Monitor shipping efficiency across different shipping modes.



\## Project Structure

```text

Retail Sales, Profitability \& Discount Analysis/

│

├── data/

│   ├── raw/

│   └── cleaned/

├── notebooks/

├── sql/

├── excel/

├── powerbi/

├── visuals/

└── README.md

```



\## Project Status

Completed data cleaning, SQL analysis, and interactive Power BI dashboard development.



\## Author

\*\*Gonipati Jims\*\*  

Aspiring Data Analyst

