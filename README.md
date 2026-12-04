# Adidas Sales Analysis | Python, SQL & Business Analytics

## Project Overview

This project focuses on analyzing an Adidas-themed retail business dataset to evaluate sales performance, customer behavior, product performance, inventory management, shipping operations, returns, marketing campaigns, and payment transactions.

The objective is to transform raw business data into meaningful insights and actionable recommendations using Python, Exploratory Data Analysis (EDA), and PostgreSQL.

**Note:** This is a portfolio project using Adidas-themed sample data. It is not based on verified internal Adidas corporate records.

## Business Objectives

- Evaluate overall sales and revenue performance.
- Identify top-performing product categories and products.
- Analyze customer segments and purchasing behavior.
- Understand inventory health and replenishment requirements.
- Evaluate shipping and delivery performance.
- Identify major product return reasons.
- Analyze marketing campaign budgets and discount strategies.
- Examine payment methods and transaction statuses.
- Develop data-driven business recommendations.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and analysis |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Exploratory Data Analysis |
| PostgreSQL | SQL business analysis |
| pgAdmin 4 | Database management |
| Git & GitHub | Version control |

## Dataset Overview

The project consists of 10 datasets covering different business operations.

| Dataset | Records |
|---|---:|
| Customers | 50,000 |
| Products | 2,000 |
| Stores | 72 |
| Orders | 200,000 |
| Order Items | 360,263 |
| Payments | 200,000 |
| Inventory | 24,000 |
| Marketing | 60 |
| Returns | 28,000 |
| Shipping | 200,000 |
| **Total** | **1,064,395** |

## Project Workflow

### 1. Data Cleaning & Preparation

Performed data cleaning and validation using Python and Pandas.

Key activities included:

- Identifying and handling duplicate records.
- Detecting missing and invalid values.
- Correcting inconsistent data formats.
- Validating numerical values and business rules.
- Identifying negative quantities and payment anomalies.
- Checking inventory status mismatches.
- Validating shipping dates and delivery durations.
- Preserving data quality flags for audit purposes.

### 2. Exploratory Data Analysis (EDA)

Conducted exploratory analysis across nine business areas:

1. Overall Business Performance
2. Sales Analysis
3. Customer Analysis
4. Product Analysis
5. Inventory Analysis
6. Shipping & Delivery Analysis
7. Returns Analysis
8. Marketing Campaign Analysis
9. Payment Analysis

Used Python visualizations to identify patterns, trends, and potential business opportunities.

### 3. SQL Business Analysis

Imported the cleaned datasets into PostgreSQL and performed SQL-based business analysis.

Key SQL concepts used:

- SELECT, WHERE, GROUP BY and ORDER BY
- Aggregate functions
- INNER JOIN and LEFT JOIN
- Subqueries
- CASE statements
- Common table expressions
- Date and time functions
- Window functions and growth calculations

## Key Business Findings

### Overall Business Performance

- Total Revenue: ₹234.07 Crore
- Total Orders: 200,000
- Total Customers: 50,000
- Total Products: 2,000
- Average Order Value: ₹11,703.74

### Sales Performance

- Running Shoes generated the highest category revenue of ₹69.45 crore.
- Lifestyle Sneakers ranked second with ₹51.96 crore.
- Online sales contributed approximately 53% of total revenue.
- Annual revenue increased consistently from 2021 to 2025.

### Customer Insights

- Regular customers represented the largest customer segment.
- Regular customers contributed approximately ₹132.55 crore in revenue.
- Customer retention represents an important opportunity for business growth.

### Product Performance

- All ten highest-revenue products belonged to the Running Shoes category.
- The highest-revenue product generated approximately ₹31.71 lakh.

### Inventory Analysis

- 94.61% of inventory records were classified as Healthy.
- 5.39% required replenishment.
- Lifestyle Sneakers had the highest number of Reorder records.

### Shipping Analysis

- 82.02% of shipments were marked as Delivered.
- Average delivery time was approximately 3.83 days.
- Delhivery handled the highest number of delivered shipments.

### Returns Analysis

- Wrong Size was the leading return reason.
- Running Shoes and Lifestyle Sneakers together accounted for approximately 36.86% of return records.
- Total refund amount was approximately ₹15.91 crore.

### Marketing Analysis

- Analyzed 60 marketing campaigns.
- Total campaign budget was approximately ₹24.39 crore.
- Seasonal campaigns accounted for the largest share of campaign spending.

### Payment Analysis

- UPI was the most frequently used payment method, accounting for 36.84% of transactions.
- Approximately 84.64% of transactions were marked as Paid.
- Payment reconciliation represents an opportunity for further improvement.

## Business Recommendations

- Strengthen marketing efforts for high-performing product categories.
- Improve online sales and customer shopping experiences.
- Develop customer retention and loyalty strategies.
- Optimize inventory replenishment based on product demand.
- Monitor delivery performance and logistics partner reliability.
- Improve product size information to reduce size-related returns.
- Track marketing campaign conversions and revenue attribution.
- Strengthen payment monitoring and reconciliation processes.

## Project Structure

```text
adidas_sales_analysis/
│
├── documentation/
│   ├── business_insights.md
│   └── column_details.txt
│
├── raw_data/
│
├── cleaned_data/
│
├── notebooks/
│   ├── data_cleaning.ipynb
│   └── exploratory_data_analysis.ipynb
│
├── sql_analysis/
│   └── adidas_sales_analysis.sql
│
└── README.md
```

## Project Limitations

- The dataset is sample data and does not represent verified Adidas corporate information.
- Marketing ROI cannot be calculated without campaign-attributed revenue and conversion data.
- Return counts alone cannot establish category-level return rates.
- Inventory records may not represent live stock levels.
- Payment differences require transaction-status-aware reconciliation.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting with raw data cleaning and validation, followed by exploratory analysis and SQL-based business investigation.

By combining Python, data visualization, and PostgreSQL, the project transforms more than one million records into meaningful business findings and practical recommendations.

It demonstrates the application of data analytics techniques to real-world-style retail business problems.