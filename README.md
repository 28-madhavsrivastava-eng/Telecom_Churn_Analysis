# Telecom Customer Churn Analysis
### Individual Data Analytics Project | Python, SQL & Business Intelligence

## 1. Project Overview

This project focuses on analysing customer churn in the telecommunications industry using Python, SQL and statistical analysis.

The objective is to identify customer behaviour patterns, understand factors associated with customer churn, and develop data-driven recommendations to improve customer retention.

The project combines exploratory data analysis, data visualisation, multiple linear regression and SQL queries to generate meaningful business insights.

## 2. Business Problem

Telecommunication companies face challenges in retaining customers due to changing customer preferences, service dissatisfaction and competitive offerings.

Customer churn directly affects business revenue and long-term profitability.

This project analyses customer information and service usage patterns to identify characteristics associated with customers leaving the company.

## 3. Key Business Question

Which customer segments and service usage patterns are associated with higher customer churn, and how can the company use this information to improve customer retention?

## 4. Dataset Description

**Dataset:** Cleaned Telecom Customer Churn Dataset

The dataset contains customer-level information, including:

- Customer account length
- State and area code
- International calling plan
- Voicemail plan
- Day, evening and night usage
- International calling usage
- Customer service calls
- Customer churn status

**Dataset size:** 2,666 customer records and 20 original variables.

**Target Variable:** Churn (0 = Retained, 1 = Churned)

## 5. Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Statsmodels
- SQL
- SQLite
- Google Colab
- GitHub

## 6. Project Methodology

### A. Python Analysis

The Python component includes:

1. Data loading and inspection.
2. Data cleaning and preprocessing.
3. Descriptive statistics.
4. Exploratory Data Analysis (EDA).
5. Identification of patterns and outliers.
6. Data visualisation.
7. Correlation analysis.
8. Multiple Linear Regression without interaction.
9. Multiple Linear Regression with interaction.
10. Model comparison and business interpretation.

### B. SQL Analysis

SQL was used to extract, filter and analyse customer information.

The project includes 12 SQL queries covering:

- SELECT and ORDER BY
- WHERE, AND and IN
- BETWEEN and LIKE
- IS NULL and COALESCE
- CASE WHEN
- COUNT, SUM, AVG, MIN and MAX
- GROUP BY and HAVING
- INNER JOIN
- LEFT JOIN
- State-wise churn analysis
- Customer usage comparison

Two relational tables, Customers and Plans, were created using SQLite.

### C. SQL-Python Integration

SQL query results were exported into CSV format and subsequently loaded into Python for further analysis.

This connects database-level analysis with Python-based analytical workflows.

## 7. Preliminary SQL Findings

The SQL analysis identified the following patterns:

- Total customers analysed: 2,666.
- Retained customers: 2,278.
- Churned customers: 388.
- Churned customers had higher average daily calling usage.
- Churned customers made more average customer service calls than retained customers.

These findings highlight differences in usage behaviour between retained and churned customers.

## 8. Business Recommendations

Based on the analytical approach, the company should consider:

1. **Customer Retention:** Identify customers showing patterns associated with higher churn risk and develop targeted retention campaigns.

2. **Customer Service Improvement:** Investigate repeated customer service interactions and address recurring complaints.

3. **Customer Segmentation:** Develop targeted engagement strategies based on customer plans and usage patterns.

4. **Usage-Based Monitoring:** Monitor changes in customer usage behaviour to identify segments requiring additional attention.

## 9. Project Structure

```text
Telecom_Churn_Analysis/
│
├── data/
│   └── Cleaned_Telecom_Churn_Dataset.csv
│
├── notebooks/
│   └── DAM_Assignment_140.ipynb
│
├── sql/
│   └── Telecom_Churn_Analysis.sql
│
├── outputs/
│   └── SQL_Churn_Analysis.csv
│
└── README.md
```

## 10. Project Objective

The ultimate objective is to demonstrate how Python, SQL and statistical techniques can be combined to solve a real-world business problem.

The analysis aims to support better customer segmentation, identify churn-related patterns and help telecom companies make informed customer retention decisions.

---

**Project Category:** Data Analytics & Business Intelligence

**Industry:** Telecommunications

**Author:** Madhav Srivastava
