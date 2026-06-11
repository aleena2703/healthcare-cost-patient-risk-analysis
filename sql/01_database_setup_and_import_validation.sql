-- ========================================================================
-- PROJECT: HEALTHCARE COST AND PATIENT RISK ANALYSIS
-- Identifying Cost Drivers, Patient Risks, and Operational Opportunities
-- FILE: 01_database_setup_and_import_validation.sql
-- ========================================================================

/*
==================================================
BUSINESS PROBLEM
==================================================

Healthcare organizations generate large volumes of
patient, admission, and billing data but often lack
visibility into healthcare cost drivers, patient
risk indicators, and operational performance.

Without these insights, management may struggle to:

• Control healthcare costs
• Identify high-risk patient groups
• Monitor healthcare utilization
• Improve operational efficiency
• Optimize resource allocation

==================================================
BUSINESS OBJECTIVE
==================================================

This project aims to help healthcare stakeholders:

• Identify major healthcare cost drivers
• Analyze patient risk patterns
• Evaluate insurance billing performance
• Monitor patient admission trends
• Improve operational decision-making

*/
-- ==================================================
-- DATABASE CREATION
-- ==================================================

CREATE DATABASE IF NOT EXISTS healthcare_db;

USE healthcare_db;

-- ==================================================
-- RAW DATA TABLE CREATION
-- ==================================================

DROP TABLE IF EXISTS healthcare_raw;

CREATE TABLE healthcare_raw (
    name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    blood_type VARCHAR(10),
    medical_condition VARCHAR(100),
    date_of_admission DATE,
    doctor VARCHAR(100),
    hospital VARCHAR(150),
    insurance_provider VARCHAR(100),
    billing_amount DECIMAL(12,2),
    room_number INT,
    admission_type VARCHAR(50),
    discharge_date DATE,
    medication VARCHAR(100),
    test_results VARCHAR(50)
);

-- ==================================================
-- DATA IMPORT
-- ==================================================

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/healthcare_dataset.csv'
INTO TABLE healthcare_raw
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ==================================================
-- DATA VALIDATION
-- ==================================================

-- Total Records Imported

SELECT
    COUNT(*) AS total_records
FROM healthcare_raw;

-- Sample Data Review

SELECT *
FROM healthcare_raw
LIMIT 10;

-- ==================================================
-- BILLING VALIDATION
-- ==================================================

-- Billing Amount Summary

SELECT
    MIN(billing_amount) AS minimum_billing,
    MAX(billing_amount) AS maximum_billing,
    ROUND(AVG(billing_amount),2) AS average_billing
FROM healthcare_raw;

-- Zero Billing Records

SELECT
    COUNT(*) AS zero_billing_records
FROM healthcare_raw
WHERE billing_amount = 0;

-- Null Billing Records

SELECT
    COUNT(*) AS null_billing_records
FROM healthcare_raw
WHERE billing_amount IS NULL;

-- Negative Billing Records

SELECT
    COUNT(*) AS negative_billing_records
FROM healthcare_raw
WHERE billing_amount < 0;

-- ==================================================
-- AGE VALIDATION
-- ==================================================

SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    ROUND(AVG(age),1) AS average_age
FROM healthcare_raw;

-- ==================================================
-- DATE VALIDATION
-- ==================================================

SELECT
    COUNT(*) AS invalid_date_records
FROM healthcare_raw
WHERE discharge_date < date_of_admission;

-- ==================================================
-- DUPLICATE RECORD CHECK
-- ==================================================

SELECT
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    date_of_admission,
    doctor,
    hospital,
    insurance_provider,
    billing_amount,
    room_number,
    admission_type,
    discharge_date,
    medication,
    test_results,
    COUNT(*) AS duplicate_count
FROM healthcare_raw
GROUP BY
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    date_of_admission,
    doctor,
    hospital,
    insurance_provider,
    billing_amount,
    room_number,
    admission_type,
    discharge_date,
    medication,
    test_results
HAVING COUNT(*) > 1;

-- ==================================================
-- DATA QUALITY CHECKPOINT
-- ==================================================

/*

Raw Records Loaded: 55,500
Zero Billing Records: 0
Null Billing Records: 0
Negative Billing Records: 108
Minimum Billing Amount: -2008.49
Maximum Billing Amount: 52764.28
Average Billing Amount: 25539.32
Patient Age Range: 13 to 89
Average Patient Age: 51.5
Invalid Date Records: 0

Duplicate records will be removed in the cleaning stage.
Negative billing records will be retained for investigation as possible billing adjustments, 
refunds, or corrections.
*/

