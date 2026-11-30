# Telecom Customer Churn Analysis (SQL)

## Overview
SQL analysis of 243,553 telecom customer records to find which factors are linked to churn. Built in MySQL Workbench.

## Dataset
- Source: Kaggle (https://www.kaggle.com/datasets/suraj520/telecom-churn-dataset)
- 243,553 customers, 14 columns: partner, gender, age, state, city, registration date, dependents, salary, calls, SMS, data usage, churn
- Partners: Airtel, BSNL, Reliance Jio, Vodafone

## Data Cleaning
- Loaded the CSV into a raw table (`churn_raw`) and kept it unchanged
- Found impossible negative values: 6,713 in calls, 7,375 in SMS, 6,050 in data usage
- Replaced them with NULL in a clean table (`churn_clean`)
- Added new columns: `tenure_days`, `age_group`, `salary_band`

## Analysis
- Overall churn rate
- Churn by age group, salary band, partner, dependents, city, and registration year
- Average usage and tenure for churned vs. retained customers
- States ranked by churn rate using a window function

## Key Findings
- Overall churn is **20.05%**
- Churn stays between **19.7% and 20.4%** across every factor tested
- Churned and retained customers have almost identical usage and tenure
- This uniform pattern suggests the dataset is **synthetic**, so no factor can be called a churn driver

## Tools
MySQL, MySQL Workbench

## Files
- `telecom_churn_analysis.sql`: all queries, with comments
