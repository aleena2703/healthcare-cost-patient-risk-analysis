# Healthcare Cost and Patient Risk Analysis

### Identifying Healthcare Cost Drivers, High-Risk Patients, and Operational Improvement Opportunities

---

## Executive Summary

Healthcare organizations generate large volumes of patient, admission, and billing data, but transforming this information into actionable business insights remains a challenge.

This project analyzes healthcare costs, patient risk indicators, insurance billing performance, and healthcare utilization trends using SQL, Python, Excel, and Power BI.

The analysis identified major healthcare cost drivers, high-cost patient segments, abnormal test result patterns, and operational trends to support data-driven healthcare decision-making.

---

## Business Problem

Healthcare administrators must balance patient outcomes, operational efficiency, and financial performance.

Without clear visibility into healthcare costs, patient risk factors, and utilization patterns, organizations may struggle to:

- Control rising healthcare expenditures.
- Identify high-risk patient populations.
- Optimize resource allocation.
- Improve operational efficiency.
- Support strategic healthcare planning.

---

## Business Objective

This project aims to:

- Identify the primary drivers of healthcare costs.
- Analyze patient risk indicators.
- Evaluate insurance billing performance.
- Monitor healthcare utilization trends.
- Support data-driven operational and financial decision-making.

---

## Tech Stack

- SQL (MySQL)
- Python (Pandas, NumPy, Matplotlib)
- Excel
- Power BI
- Git & GitHub

---

## Project Highlights

- Built an end-to-end healthcare analytics solution using SQL, Python, Excel, and Power BI.
- Cleaned and validated 55,500 healthcare records.
- Removed duplicate records and prepared an analysis-ready dataset.
- Identified healthcare cost drivers and patient risk indicators.
- Performed business and advanced SQL analysis to uncover actionable insights.
- Developed an interactive Power BI dashboard for healthcare performance monitoring.
- Generated business recommendations to support healthcare decision-making.

---

## Dataset Overview

### Dataset Summary

| Metric | Value |
|----------|----------:|
| Original Records | 55,500 |
| Duplicate Records Removed | 534 |
| Final Records | 54,966 |
| Total Columns | 15 |
| Medical Conditions | 6 |
| Insurance Providers | 5 |
| Admission Types | 3 |
| Test Result Categories | 3 |
| Negative Billing Adjustment Records | 106 |

### Dataset Columns

- Name
- Age
- Gender
- Blood Type
- Medical Condition
- Date of Admission
- Doctor
- Hospital
- Insurance Provider
- Billing Amount
- Room Number
- Admission Type
- Discharge Date
- Medication
- Test Results

---

## Project Workflow

### SQL Analysis

- Database Setup & Validation
- Data Cleaning
- Business Analysis
- Advanced SQL Analysis
- Final Business Insights

### Python Analysis

- Data Validation
- Feature Engineering
- Exploratory Data Analysis (EDA)
- Insight Generation

### Excel Reporting

- KPI Reporting
- Pivot Table Analysis
- Healthcare Summary Reporting

### Power BI Dashboard

- Interactive Dashboard Development
- Healthcare KPI Monitoring
- Executive Reporting

---

## Data Cleaning Summary

The dataset was validated and cleaned before analysis.

### Cleaning Activities

- Removed 534 duplicate records.
- Validated missing values.
- Verified billing amount integrity.
- Identified 106 negative billing adjustment records.
- Validated patient age ranges.
- Verified admission and discharge date consistency.

### Outcome

A clean dataset containing **54,966 healthcare records** was prepared for analysis.

---

## Key Business Insights

### 1. Healthcare Cost Drivers

Diabetes generated the highest healthcare billing at approximately **$236.47M**, making it the leading healthcare cost driver.

### 2. Insurance Billing Performance

Cigna and Medicare recorded the highest billing amounts among insurance providers, contributing significantly to overall healthcare expenditure.

### 3. High-Cost Patient Segment

High-Cost patients represented **22,460 patients (40.86% of the patient population)** and generated approximately **$900.23M** in healthcare billing.

### 4. Age Group Analysis

Patients aged **65+** generated the highest healthcare expenditure, contributing approximately **$409.34M** in total billing.

### 5. Patient Risk Indicators

**18,437 patients (33.54%)** recorded abnormal test results, highlighting a significant patient population requiring closer monitoring and follow-up.

### 6. Healthcare Utilization

Medium-Stay patients represented the largest patient segment (**23,745 patients**), indicating the highest healthcare utilization level.

---

## Recommendations

- Prioritize cost-control initiatives for high-billing medical conditions such as Diabetes and Obesity.
- Develop targeted care-management programs for High-Cost patient segments.
- Strengthen monitoring procedures for patients with abnormal test results.
- Improve discharge planning and resource allocation for medium and long-stay patients.
- Monitor healthcare KPIs through interactive dashboards to support operational decision-making.

---

## Expected Business Impact

- Improved visibility into healthcare cost drivers.
- Better management of high-cost patient populations.
- Improved healthcare resource allocation.
- Earlier identification of patient risk indicators.
- Enhanced operational efficiency.
- More effective data-driven healthcare decision-making.

---

## Power BI Dashboard

The interactive dashboard provides visibility into:

- Healthcare Cost Drivers
- Insurance Billing Performance
- Patient Risk Indicators
- Patient Demographics
- Length-of-Stay Distribution
- High-Cost Patient Monitoring
- Healthcare Operational Trends

---

## Dashboard Preview

![Healthcare Dashboard](images/healthcare_dashboard.png)

---

## Project Structure

```text
healthcare_project/
│
├── README.md
│
├── data
│   ├── raw
│   │   └── healthcare_dataset.csv
│   │
│   └── clean
│       └── healthcare_cleaned_for_reporting.csv
│
├── sql
│   ├── 01_database_setup_and_import_validation.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_business_analysis.sql
│   ├── 04_advanced_sql_analysis.sql
│   └── 05_final_business_insights.sql
│
├── python
│   └── healthcare_eda.ipynb
│
├── excel
│   └── healthcare_cost_patient_risk_analysis.xlsx
│
├── power_bi
│   └── healthcare_dashboard.pbix
│
└── images
    └── healthcare_dashboard.png
```


## Conclusion

This project demonstrates an end-to-end healthcare analytics workflow using SQL, Python, Excel, and Power BI.

The analysis identified major healthcare cost drivers, high-cost patient segments, patient risk indicators, insurance billing trends, and operational opportunities.

The insights generated through this project can support healthcare administrators in improving cost visibility, optimizing resource allocation, strengthening patient risk management, and enabling data-driven healthcare decision-making.