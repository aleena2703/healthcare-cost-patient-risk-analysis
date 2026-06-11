-- ======================================================================
-- PROJECT: HEALTHCARE COST AND PATIENT RISK ANALYSIS
-- Identifying Cost Drivers, Patient Risks, and Operational Opportunities
-- FILE: 04_advanced_sql_analysis.sql
-- ======================================================================

-- ==================================================
-- ADVANCED SQL ANALYSIS OBJECTIVE
-- ==================================================

USE healthcare_db;

-- ==================================================
-- 1. BILLING CONTRIBUTION BY MEDICAL CONDITION
-- ==================================================

-- Q1. What percentage of total billing is contributed by each medical condition?

WITH total_cost AS (
    SELECT
        SUM(billing_amount) AS overall_billing
    FROM healthcare_clean
)
SELECT
    medical_condition,
    COUNT(*) AS total_patients,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(
        SUM(billing_amount) * 100.0 /
        (SELECT overall_billing FROM total_cost),
        2
    ) AS billing_percentage
FROM healthcare_clean
GROUP BY medical_condition
ORDER BY billing_percentage DESC;

-- ==================================================
-- 2. PATIENT COST SEGMENTATION
-- ==================================================

-- Q2. How are patients distributed across billing cost segments?

SELECT
    CASE
        WHEN billing_amount < 0 THEN 'Billing Adjustment'
        WHEN billing_amount BETWEEN 0 AND 9999.99 THEN 'Low Cost'
        WHEN billing_amount BETWEEN 10000 AND 30000 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS cost_segment,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS patient_percentage,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_billing
FROM healthcare_clean
GROUP BY
    CASE
        WHEN billing_amount < 0 THEN 'Billing Adjustment'
        WHEN billing_amount BETWEEN 0 AND 9999.99 THEN 'Low Cost'
        WHEN billing_amount BETWEEN 10000 AND 30000 THEN 'Medium Cost'
        ELSE 'High Cost'
    END
ORDER BY total_billing DESC;

-- ==================================================
-- 3. HOSPITAL COST RANKING
-- ==================================================

-- Q3. Which hospitals rank highest by average billing?
-- A minimum patient threshold is applied because the dataset
-- contains many hospitals with very small patient counts.

WITH hospital_cost AS (
    SELECT
        hospital,
        COUNT(*) AS total_patients,
        ROUND(SUM(billing_amount), 2) AS total_billing,
        ROUND(AVG(billing_amount), 2) AS average_billing
    FROM healthcare_clean
    GROUP BY hospital
    HAVING COUNT(*) >= 20
)
SELECT
    hospital,
    total_patients,
    total_billing,
    average_billing,
    DENSE_RANK() OVER (ORDER BY average_billing DESC) AS billing_rank
FROM hospital_cost
ORDER BY billing_rank
LIMIT 10;

-- ==================================================
-- 4. TOP COST CONDITION BY INSURANCE PROVIDER
-- ==================================================

-- Q4. What is the highest-cost medical condition for each insurance provider?

WITH provider_condition_cost AS (
    SELECT
        insurance_provider,
        medical_condition,
        COUNT(*) AS total_patients,
        ROUND(SUM(billing_amount), 2) AS total_billing,
        ROUND(AVG(billing_amount), 2) AS average_billing
    FROM healthcare_clean
    GROUP BY insurance_provider, medical_condition
),
ranked_conditions AS (
    SELECT
        insurance_provider,
        medical_condition,
        total_patients,
        total_billing,
        average_billing,
        ROW_NUMBER() OVER (
            PARTITION BY insurance_provider
            ORDER BY total_billing DESC
        ) AS condition_rank
    FROM provider_condition_cost
)
SELECT
    insurance_provider,
    medical_condition,
    total_patients,
    total_billing,
    average_billing
FROM ranked_conditions
WHERE condition_rank = 1
ORDER BY total_billing DESC;

-- ==================================================
-- 5. LENGTH OF STAY SEGMENTATION
-- ==================================================

-- Q5. How are patients distributed by length-of-stay segment?

SELECT
    CASE
        WHEN DATEDIFF(discharge_date, date_of_admission) <= 7 THEN 'Short Stay'
        WHEN DATEDIFF(discharge_date, date_of_admission) BETWEEN 8 AND 20 THEN 'Medium Stay'
        ELSE 'Long Stay'
    END AS stay_segment,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS patient_percentage,
    ROUND(SUM(billing_amount), 2) AS total_billing,
    ROUND(AVG(billing_amount), 2) AS average_billing,
    ROUND(AVG(DATEDIFF(discharge_date, date_of_admission)), 2) AS average_length_of_stay
FROM healthcare_clean
GROUP BY
    CASE
        WHEN DATEDIFF(discharge_date, date_of_admission) <= 7 THEN 'Short Stay'
        WHEN DATEDIFF(discharge_date, date_of_admission) BETWEEN 8 AND 20 THEN 'Medium Stay'
        ELSE 'Long Stay'
    END
ORDER BY average_length_of_stay DESC;

-- ==================================================
-- 6. ABNORMAL TEST RESULT RATE BY CONDITION
-- ==================================================

-- Q6. Which medical conditions have the highest abnormal test result rate?
-- Note: LIKE is used because earlier validation showed direct equality
-- did not return correct abnormal-case counts in MySQL output.

SELECT
    medical_condition,
    COUNT(*) AS total_patients,
    SUM(
        CASE
            WHEN test_results LIKE 'Abnormal' THEN 1
            ELSE 0
        END
    ) AS abnormal_cases,
    ROUND(
        SUM(
            CASE
                WHEN test_results LIKE 'Abnormal' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS abnormal_rate_percentage
FROM healthcare_clean
GROUP BY medical_condition
ORDER BY abnormal_rate_percentage DESC;

-- ==================================================
-- 7. ADMISSION TYPE COST RANKING BY CONDITION
-- ==================================================

-- Q7. For each medical condition, which admission type has the highest average billing?

WITH condition_admission_cost AS (
    SELECT
        medical_condition,
        admission_type,
        COUNT(*) AS total_patients,
        ROUND(SUM(billing_amount), 2) AS total_billing,
        ROUND(AVG(billing_amount), 2) AS average_billing
    FROM healthcare_clean
    GROUP BY medical_condition, admission_type
),
ranked_admissions AS (
    SELECT
        medical_condition,
        admission_type,
        total_patients,
        total_billing,
        average_billing,
        ROW_NUMBER() OVER (
            PARTITION BY medical_condition
            ORDER BY average_billing DESC
        ) AS admission_rank
    FROM condition_admission_cost
)
SELECT
    medical_condition,
    admission_type,
    total_patients,
    total_billing,
    average_billing
FROM ranked_admissions
WHERE admission_rank = 1
ORDER BY average_billing DESC;


