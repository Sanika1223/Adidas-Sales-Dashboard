# Adidas Sales Analysis | Python, SQL, Power BI & Business Analytics

## Project Overview

This project is an end-to-end retail data analytics project using Adidas-themed sample data. It explores sales performance, customer behavior, product performance, inventory management, shipping operations, returns, marketing campaigns, and payment transactions.

The project transforms raw business data into meaningful insights and interactive visualizations using **Python, Pandas, PostgreSQL, SQL, and Power BI**.

**Note:** This is a portfolio project using Adidas-themed sample data. It does not represent verified internal Adidas corporate records.

## Business Objectives

- Evaluate overall sales and revenue performance.
- Identify top-performing product categories and products.
- Analyze customer segments and purchasing behavior.
- Understand inventory health and replenishment requirements.
- Evaluate shipping and delivery performance.
- Identify major product return reasons.
- Analyze marketing campaign budgets and discount strategies.
- Examine payment methods and transaction statuses.
- Build an interactive Power BI dashboard.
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
| PostgreSQL | Database management and SQL analysis |
| pgAdmin 4 | Database administration |
| Power BI | Interactive dashboards and business reporting |
| DAX | Measures and calculations |
| Git & GitHub | Version control and project hosting |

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
- Common Table Expressions (CTEs)
- Date and time functions
- Window functions and growth calculations

### 4. Power BI Dashboard Development

Developed an interactive four-page Power BI dashboard to present key business metrics and analytical findings.

**Dashboard Pages:**

#### Page 1 — Executive Overview
- Overall business performance
- Revenue and average order value trends
- Revenue by product category
- Sales channel performance
- Top-performing products
- Regional sales performance
- Order status distribution

![Executive Overview](Screenshot/Page1.png)

#### Page 2 — Sales & Product Analysis
- Units sold by product category
- Top 10 products by units sold
- Revenue by product collection
- Revenue by target gender
- Monthly revenue trends
- Revenue by product subcategory

![Sales & Product Analysis](Screenshot/Page2.png)

#### Page 3 — Customer Analysis
- Customer loyalty distribution
- Customer demographics by gender
- Customer segment distribution
- Customer age distribution
- Revenue by customer segment
- Customer registration trends

![Customer Analysis](Screenshot/Page3.png)

#### Page 4 — Inventory & Operations
- Available inventory by product category
- Inventory stock status distribution
- Inventory health by product category
- Shipment status distribution
- Average delivery time by logistics partner

![Inventory & Operations](Screenshot/Page4.png)

The dashboard includes interactive slicers to explore business performance across relevant categories, customer segments, loyalty tiers, inventory statuses, delivery partners, and shipment statuses.

## 5. Data Modelling & Relationships

Created a relational data model in Power BI by connecting the 10 cleaned datasets to enable cross-table analysis and interactive reporting.

### Data Model Overview

The model contains the following tables:

- Customers
- Products
- Stores
- Orders
- Order Items
- Payments
- Inventory
- Marketing
- Returns
- Shipping

### Relationships Established

Created nine active relationships between the relevant tables:

| Primary Table | Related Table | Relationship |
|---|---|---|
| Customers | Orders | One-to-Many |
| Stores | Orders | One-to-Many |
| Orders | Order Items | One-to-Many |
| Products | Order Items | One-to-Many |
| Orders | Payments | One-to-One |
| Orders | Shipping | One-to-One |
| Orders | Returns | One-to-Many |
| Products | Returns | One-to-Many |
| Products | Inventory | One-to-Many |

### Modelling Approach

- Established primary key and foreign key relationships between relevant tables.
- Used one-to-many relationships for customer, product, order, store, inventory, and return analysis.
- Configured one-to-one relationships for payment and shipping tables.
- Used appropriate cross-filter directions to support report interactions.
- Kept the Marketing table disconnected because its target category field does not provide a unique product-level relationship key.

### Power BI Model View

The following screenshot illustrates the relationships and structure of the Power BI data model.

![Power BI Data Model](Screenshot/ModelView.png)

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
├── dashboard_screenshots/
│   ├── executive_overview.png
│   ├── sales_product_analysis.png
│   ├── customer_analysis.png
│   └── inventory_operations.png
│
├── Adidas_Sales_Analysis.pbix
├── README.md
└── .gitignore
```

## Project Limitations

- The dataset is sample data and does not represent verified Adidas corporate information.
- Marketing ROI cannot be calculated without campaign-attributed revenue and conversion data.
- Return counts alone cannot establish category-level return rates.
- Inventory records may not represent live stock levels.
- Payment differences require transaction-status-aware reconciliation.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, starting with raw data cleaning and validation, followed by exploratory data analysis, SQL-based business investigation, and interactive Power BI dashboard development.

By combining Python, Pandas, PostgreSQL, SQL, and Power BI, the project transforms more than one million records into meaningful business findings and practical recommendations.

It demonstrates the application of data analytics techniques to real-world-style retail business problems.