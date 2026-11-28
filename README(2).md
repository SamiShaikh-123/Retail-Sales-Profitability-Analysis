# Retail Sales & Profitability Analysis

## Project Overview
This project analyzes the Sample Superstore retail dataset to understand sales performance, profitability, product and category performance, regional results, and the relationship between discounts and profit.

The project uses Excel, Python, SQL, and Power BI in a practical data analysis workflow.

## Business Objectives
- Understand overall sales and profit performance.
- Compare performance across regions and product categories.
- Identify top-performing products.
- Examine monthly sales trends.
- Investigate loss-making sub-categories and high-discount transactions.
- Present findings in an interactive Power BI dashboard.

## Dataset
- **Dataset:** Sample Superstore
- **Records:** 9,994 rows
- **Columns:** 21
- **Analysis period:** 2014–2017

The repository includes the original CSV dataset and a cleaned CSV file used during the analysis.

## Tools Used

| Tool | Work performed |
|---|---|
| Excel | Data review, calculations, summaries, and business analysis |
| Python (Pandas) | Data inspection, cleaning, transformations, grouping, and analysis |
| SQL (PostgreSQL) | Table creation, data queries, monthly trends, and profitability analysis |
| Power BI | Interactive dashboard with KPI cards, charts, and slicers |

## Project Structure

```text
Retail-Sales-Profitability-Analysis/
├── Screenshots/
│   ├── PowerBI/
│   ├── Python/
│   └── SQL/
├── cleaned2_superstore.csv
├── Sample - Superstore.csv
├── Retail_sales.py
├── sql.sql
├── power bi.pbix
├── Retail_Sales_Profitability_Analysis_Final_Report.docx
└── README.md
```

## Key Findings
- The dataset contains 9,994 records and 21 columns.
- The data quality checks found no missing values and no exact duplicate rows in the checks performed.
- The West region recorded the highest sales and profit among the four regions.
- The South region had lower sales than the Central region but higher profit.
- Tables, Bookcases, and Supplies showed negative overall profit in the SQL sub-category analysis.
- The analysis identified transactions with high discounts and non-positive profit. This association does not by itself prove that discounts caused the losses.
- Product-level and monthly sales analyses were also performed.

## Power BI Dashboard
The Power BI report includes KPI cards, sales comparisons by region and category, and slicers for interactive exploration.

To explore the dashboard, open `power bi.pbix` in Microsoft Power BI Desktop. A static dashboard image is available in `Screenshots/PowerBI/`.

If you later publish a public Power BI link, add it here. Do not use public sharing for confidential data.

## Project Report
The detailed analysis report is available in:
`Retail_Sales_Profitability_Analysis_Final_Report.docx`

## How to Explore
1. Review the screenshots in the `Screenshots` folders.
2. Read the Word report for the methodology, findings, and recommendations.
3. Open `Retail_sales.py` to review the Python analysis.
4. Open `sql.sql` to review the SQL queries.
5. Open `power bi.pbix` in Power BI Desktop to interact with the dashboard.
6. Review the CSV files to inspect the source and cleaned data.

## Notes
- The currency unit is not specified, so figures are not labeled as INR or USD.
- Results should be interpreted in the context of the Sample Superstore dataset.
- Interactive dashboard features are available in the `.pbix` file when opened in Power BI Desktop.

---
**Project:** Retail Sales & Profitability Analysis  
**Author:** Sami Shaikh
