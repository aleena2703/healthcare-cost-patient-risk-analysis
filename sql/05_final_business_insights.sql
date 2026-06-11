-- ===========================================================================
-- PROJECT: HEALTHCARE COST AND PATIENT RISK ANALYSIS
-- Identifying Cost Drivers, Patient Risks, and Operational Opportunities
-- FILE: 05_final_business_insights.sql
-- ===========================================================================

USE healthcare_db;

-- ==================================================
-- EXECUTIVE SUMMARY
-- ==================================================

-- Analyzed 54,966 cleaned healthcare records to identify:
-- 1. Healthcare cost drivers
-- 2. Insurance billing patterns
-- 3. Patient risk indicators
-- 4. Operational efficiency opportunities

-- ==================================================
-- KEY INSIGHTS
-- ==================================================

-- Insight 1:
-- Diabetes generated the highest total billing
-- ($236.47M) and contributed 16.84% of total healthcare spending.

-- Insight 2:
-- High-Cost patients represented 40.86% of patients
-- (22,460 patients) and generated approximately
-- $900.23M in healthcare billing.

-- Insight 3:
-- Cigna and Medicare recorded the highest total
-- billing amounts among insurance providers.

-- Insight 4:
-- Patients aged 65+ generated the highest healthcare
-- expenditure, contributing approximately  $409.34M
-- in total billing.

-- Insight 5:
-- Abnormal test results accounted for 33.54% of all
-- patient records, indicating a significant patient
-- risk population.

-- Insight 6:
-- Medium-Stay patients represented the largest patient
-- segment (43.20%) and generated the highest total billing.

-- ==================================================
-- RECOMMENDATIONS
-- ==================================================

-- Recommendation 1:
-- Prioritize cost-control initiatives for Diabetes
-- and Obesity, which are the largest healthcare
-- cost drivers.

-- Recommendation 2:
-- Develop targeted care management programs for
-- High-Cost patients to improve outcomes and
-- optimize healthcare spending.

-- Recommendation 3:
-- Strengthen monitoring and follow-up procedures
-- for patients with abnormal test results.

-- Recommendation 4:
-- Improve discharge planning and resource allocation
-- to better manage medium and long-stay patients.

-- Recommendation 5:
-- Monitor key healthcare KPIs through dashboards:
-- • Total Billing
-- • Average Billing
-- • High-Cost Patient %
-- • Abnormal Test Rate
-- • Length of Stay
-- • Insurance Billing

-- ==================================================
-- EXPECTED BUSINESS IMPACT
-- ==================================================

-- • Improved visibility into healthcare cost drivers
-- • Better management of high-cost patient groups
-- • Improved operational efficiency and resource planning
-- • Earlier identification of patient risk factors
-- • More data-driven healthcare decision-making

