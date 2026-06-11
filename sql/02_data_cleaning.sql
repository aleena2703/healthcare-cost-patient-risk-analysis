-- =======================================================================
-- PROJECT: HEALTHCARE COST AND PATIENT RISK ANALYSIS
-- Identifying Cost Drivers, Patient Risks, and Operational Opportunities
-- FILE: 02_data_cleaning.sql
-- =======================================================================

USE healthcare_db;

-- ==================================================
-- STEP 1: CREATE CLEAN TABLE
-- ==================================================

DROP TABLE IF EXISTS healthcare_clean;

CREATE TABLE healthcare_clean AS
SELECT DISTINCT
    TRIM(name) AS name,
    age,
    TRIM(gender) AS gender,
    TRIM(blood_type) AS blood_type,
    TRIM(medical_condition) AS medical_condition,
    date_of_admission,
    TRIM(doctor) AS doctor,
    TRIM(hospital) AS hospital,
    TRIM(insurance_provider) AS insurance_provider,
    billing_amount,
    room_number,
    TRIM(admission_type) AS admission_type,
    discharge_date,
    TRIM(medication) AS medication,
    TRIM(test_results) AS test_results
FROM healthcare_raw;

-- ==================================================
-- STEP 2: DUPLICATE REMOVAL VALIDATION
-- ==================================================

SELECT
    (SELECT COUNT(*) FROM healthcare_raw) AS raw_records,
    (SELECT COUNT(*) FROM healthcare_clean) AS cleaned_records,
    (SELECT COUNT(*) FROM healthcare_raw)
    -
    (SELECT COUNT(*) FROM healthcare_clean)
    AS duplicate_records_removed;

-- ==================================================
-- STEP 3: MISSING VALUE VALIDATION
-- ==================================================

SELECT
    SUM(CASE WHEN name IS NULL THEN 1 ELSE 0 END) AS missing_name,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS missing_gender,
    SUM(CASE WHEN medical_condition IS NULL THEN 1 ELSE 0 END) AS missing_medical_condition,
    SUM(CASE WHEN date_of_admission IS NULL THEN 1 ELSE 0 END) AS missing_admission_date,
    SUM(CASE WHEN discharge_date IS NULL THEN 1 ELSE 0 END) AS missing_discharge_date,
    SUM(CASE WHEN insurance_provider IS NULL THEN 1 ELSE 0 END) AS missing_insurance_provider,
    SUM(CASE WHEN billing_amount IS NULL THEN 1 ELSE 0 END) AS missing_billing_amount,
    SUM(CASE WHEN test_results IS NULL THEN 1 ELSE 0 END) AS missing_test_results
FROM healthcare_clean;

-- ==================================================
-- STEP 4: BILLING VALIDATION
-- ==================================================

SELECT
    COUNT(*) AS negative_billing_records
FROM healthcare_clean
WHERE billing_amount < 0;

SELECT
    MIN(billing_amount) AS minimum_billing,
    MAX(billing_amount) AS maximum_billing,
    ROUND(AVG(billing_amount),2) AS average_billing
FROM healthcare_clean;

-- ==================================================
-- STEP 5: AGE VALIDATION
-- ==================================================

SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    ROUND(AVG(age),1) AS average_age
FROM healthcare_clean;

-- ==================================================
-- STEP 6: DATE VALIDATION
-- ==================================================

SELECT
    COUNT(*) AS invalid_date_records
FROM healthcare_clean
WHERE discharge_date < date_of_admission;

-- ==================================================
-- STEP 7: FINAL CLEAN DATASET SUMMARY
-- ==================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT medical_condition) AS total_medical_conditions,
    COUNT(DISTINCT hospital) AS total_hospitals,
    COUNT(DISTINCT insurance_provider) AS total_insurance_providers,
    ROUND(SUM(billing_amount),2) AS total_billing_amount,
    ROUND(AVG(billing_amount),2) AS average_billing_amount
FROM healthcare_clean;

-- ==================================================
-- DATA CLEANING SUMMARY
-- ==================================================

/*
Cleaning Results

 Removed duplicate records

 Standardized text fields using TRIM()

 Validated missing values

 Validated billing amount ranges

 Validated patient age ranges

 Validated admission and discharge dates

 Created healthcare_clean table for analysis
 
DATA QUALITY RESULTS

Raw Records: 55,500

Clean Records: 54,966

Duplicate Records Removed: 534

Missing Values: 0

Negative Billing Records: 106

Invalid Date Records: 0
*/


