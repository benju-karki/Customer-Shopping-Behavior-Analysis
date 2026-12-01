# Customer Shopping Behavior Analysis 

An end-to-end data analytics project exploring customer shopping behavior using Python, PostgreSQL, SQL, and Power BI.

## Project Overview

This project analyzes customer shopping data to identify purchasing patterns, understand customer preferences, evaluate product performance, and generate actionable business recommendations.

The workflow covers data cleaning and preparation in Python, database integration with PostgreSQL, exploratory SQL analysis, and interactive data visualization using Power BI.

## Business Questions

This analysis explores questions such as:

- Which product categories generate the most revenue?
- How does purchasing behavior vary across seasons and age groups?
- How do subscribers and non-subscribers compare?
- Which payment methods are associated with higher average purchase amounts?
- Which products receive the highest customer ratings?
- How can businesses improve customer retention and marketing strategies?

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preparation |
| Pandas, NumPy | Data manipulation and feature engineering |
| PostgreSQL | Database storage and management |
| SQL | Business analysis and querying |
| Power BI | Dashboard development and visualization |
| Jupyter Notebook | Analysis documentation |
| Git & GitHub | Version control |

## Project Workflow

### 1. Data Cleaning and Preparation

Used Python and Pandas to prepare the dataset for analysis.

Key tasks included:
- Examined the dataset structure and identified missing values.
- Identified 37 missing values in customer review ratings.
- Imputed missing review ratings using the median rating within each product category.
- Standardized column names into snake_case.
- Checked potentially redundant columns and removed `promo_code_used`.
- Created an `age_group` feature using quartile-based age segmentation.
- Created a `purchase_frequency_days` feature.
- Prepared the cleaned dataset for PostgreSQL.

### 2. PostgreSQL Database Integration

Loaded the cleaned dataset into PostgreSQL for structured data storage and querying.

The primary analysis table is named `customer`.

### 3. SQL Analysis

Performed 13 business-focused SQL analyses, including:

1. Top 10 most expensive purchases
2. Overall sales performance
3. Revenue by product category
4. Seasonal sales analysis
5. Customer ratings by category
6. Customer age analysis
7. Purchase distribution by location
8. Top-rated products
9. Customer spending segmentation
10. Subscribers vs. non-subscribers
11. Purchasing behavior by payment method
12. Top 10 revenue-generating locations
13. Revenue by age group

### 4. Power BI Dashboard

Developed a dashboard to communicate the findings through KPIs, charts, and interactive report filters.

**Dashboard features:**
- Total Revenue
- Average Purchase Amount
- Total Purchases
- Average Review Rating
- Revenue by Category
- Revenue by Season
- Revenue by Gender
- Revenue by Age Group
- Revenue by Location
- Revenue by Payment Method
- Revenue by Shipping Type
- Top 5 Purchased Products

The report includes slicers for category, gender, season, subscription status, and location.

![Customer Shopping Dashboard](PowerBI/Customer_Shopping_Dashboard.png)

## Key Findings

Based on the analysis of 3,900 purchase records:

| Metric | Result |
|---|---:|
| Total Revenue | $233,081 |
| Average Purchase Amount | $59.76 |
| Total Purchases | 3,900 |
| Highest Revenue Age Group | Young Adult ($62,143) |
| Highest Average Purchase by Payment Method | Debit Card ($60.92) |

Additional observations:
- Non-subscribers accounted for 2,847 purchases and $170,436 in revenue.
- Subscribers accounted for 1,053 purchases and $62,645 in revenue.
- Gloves had the highest average product rating at 3.86.
- The Medium spending segment contained the largest number of purchases.

*Note: Purchase counts represent transaction records, not necessarily distinct customers.*

## Business Recommendations

Based on the findings, the analysis suggests:

1. **Improve Subscription Adoption:** Explore targeted incentives to encourage non-subscribers to join subscription programs.
2. **Strengthen Customer Loyalty:** Develop retention strategies and repeat-purchase rewards for medium- and low-spending segments.
3. **Optimize Discount Strategies:** Evaluate discount effectiveness alongside profit margins and purchasing behavior.
4. **Improve Product Positioning:** Use customer ratings and sales performance together when prioritizing products.
5. **Use Targeted Marketing:** Explore age-group and payment-method patterns when designing marketing campaigns.

## Repository Structure

```text
customer-shopping-behavior-analysis/
│
├── data/
│   ├── cleaned_customer.csv
│   └── customer_shopping_behavior.csv
│
├── Notebooks/
│   ├── Business Problem Document.pdf
│   └── Customer_Shopping_Behavior_Analysis.ipynb
│
├── PowerBI/
│   ├── Customer_Shopping_Dashboard.png
│   └── Customer_Shopping_Behavior_Report.pdf
│
├── Reports/
│   └── Customer_Shopping_Behavior_Analysis_Report.pdf
│
├── sql/
│   └── customer_behavior_sql_queries.sql
│
├── .gitignore
├── LICENSE
└── README.md
```

## How to Explore the Project

1. Review the Jupyter Notebook in the `Notebooks/` directory to understand the data preparation process.
2. Review the SQL queries in `sql/` to explore the business analysis.
3. Open the dashboard screenshot and report in `PowerBI/` to review the visualizations.
4. Review the final analysis report in `Reports/` for the detailed findings and recommendations.

## Dataset Attribution

The original customer shopping behavior dataset was obtained from the GitHub repository:

[Customer Trends Data Analysis – Amlan Mohanty](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)

The original dataset is attributed to its creator. Please refer to the original repository's licensing information for dataset redistribution terms.

## License

This repository includes an MIT License. Please refer to the `LICENSE` file for its terms and verify the licensing scope of any third-party materials included in this project.

---

**Project Focus:** Data Analytics | Python | PostgreSQL | SQL | Power BI
