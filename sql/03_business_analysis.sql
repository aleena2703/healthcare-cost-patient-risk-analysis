-- ======================================================================
-- PROJECT: HEALTHCARE COST AND PATIENT RISK ANALYSIS
-- Identifying Cost Drivers, Patient Risks, and Operational Opportunities
-- FILE: 03_business_analysis.sql
-- ======================================================================

USE healthcare_db;

-- ==================================================
-- 1. HEALTHCARE COST DRIVER ANALYSIS
-- ==================================================

-- Q1. Which medical conditions generate the highest total billing?

SELECT
    medical_condition,
    COUNT(*) AS total_patients,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_clean
GROUP BY medical_condition
ORDER BY total_billing DESC;

-- ==================================================
-- 2. ADMISSION TYPE BILLING ANALYSIS
-- ==================================================

-- Q2. Which admission types generate the highest billing?

SELECT
    admission_type,
    COUNT(*) AS total_patients,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_clean
GROUP BY admission_type
ORDER BY total_billing DESC;

-- ==================================================
-- 3. INSURANCE BILLING ANALYSIS
-- ==================================================

-- Q3. Which insurance providers contribute the highest billing?

SELECT
    insurance_provider,
    COUNT(*) AS total_claims,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_claim_cost
FROM healthcare_clean
GROUP BY insurance_provider
ORDER BY total_billing DESC;

-- ==================================================
-- 4. OPERATIONAL EFFICIENCY ANALYSIS
-- ==================================================

-- Q4. Which medical conditions have the longest average length of stay?

SELECT
    medical_condition,
    COUNT(*) AS total_patients,
    ROUND(AVG(DATEDIFF(discharge_date, date_of_admission)), 2) AS average_length_of_stay,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_clean
GROUP BY medical_condition
ORDER BY average_length_of_stay DESC;

-- ==================================================
-- 5. PATIENT RISK ANALYSIS
-- ==================================================

-- Q5. What is the distribution of patient test results?

SELECT
    test_results,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS patient_percentage
FROM healthcare_clean
GROUP BY test_results
ORDER BY total_patients DESC;

-- ==================================================
-- 6. DEMOGRAPHIC COST ANALYSIS
-- ==================================================

-- Q6. Which age groups contribute the highest billing?

SELECT
    CASE
        WHEN age < 18 THEN 'Under 18'
        WHEN age BETWEEN 18 AND 35 THEN '18-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age BETWEEN 51 AND 65 THEN '51-65'
        ELSE '65+'
    END AS age_group,
    COUNT(*) AS total_patients,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_clean
GROUP BY
    CASE
        WHEN age < 18 THEN 'Under 18'
        WHEN age BETWEEN 18 AND 35 THEN '18-35'
        WHEN age BETWEEN 36 AND 50 THEN '36-50'
        WHEN age BETWEEN 51 AND 65 THEN '51-65'
        ELSE '65+'
    END
ORDER BY total_billing DESC;

-- ==================================================
-- BUSINESS ANALYSIS SUMMARY
-- ==================================================

/*
This file answers the core business analysis questions:

1. Which medical conditions generate the highest healthcare costs?
2. Which admission types generate the highest billing?
3. Which insurance providers contribute the most billing?
4. Which medical conditions have the longest average hospital stay?
5. What is the patient test result distribution?
6. Which age groups contribute the highest billing?


*/

