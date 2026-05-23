-- ============================================================
-- SQL Portfolio: Western Sydney Health Data Analysis
-- Author: Ryo Arimura | Student ID: 14624338
-- Subject: 43030 Professional Practice in Computing — UTS
-- Dataset: western_sydney_health_survey_clean.csv
--   (loaded as table: health_survey)
-- Purpose: Demonstrate SQL competency for the WentWest
--   Data Analyst role — covering basic queries through to
--   cohort analysis, window functions, and trend analysis.
-- ============================================================


-- ──────────────────────────────────────────────────────────
-- SECTION 1: Basic Queries & Filtering
-- ──────────────────────────────────────────────────────────

-- Query 1: Preview the dataset
SELECT *
FROM health_survey
LIMIT 10;


-- Query 2: Count total respondents
SELECT COUNT(*) AS total_respondents
FROM health_survey;


-- Query 3: Filter respondents with Diabetes
SELECT respondent_id, age, gender, suburb, gp_visits_last_year
FROM health_survey
WHERE primary_condition = 'Diabetes'
ORDER BY gp_visits_last_year DESC;


-- Query 4: Respondents without a regular GP aged 50+
-- (potential gap in primary care access)
SELECT respondent_id, age, suburb, primary_condition
FROM health_survey
WHERE has_regular_gp = 'No'
  AND age >= 50
ORDER BY age DESC;


-- ──────────────────────────────────────────────────────────
-- SECTION 2: Aggregations & Grouping
-- ──────────────────────────────────────────────────────────

-- Query 5: Average GP visits by primary condition
SELECT
    primary_condition,
    COUNT(*)                              AS respondent_count,
    ROUND(AVG(gp_visits_last_year), 2)   AS avg_gp_visits,
    ROUND(AVG(satisfaction_score), 2)    AS avg_satisfaction
FROM health_survey
WHERE primary_condition != 'Not Recorded'
GROUP BY primary_condition
ORDER BY avg_gp_visits DESC;


-- Query 6: Respondent count and avg BMI by suburb
SELECT
    suburb,
    COUNT(*)                 AS respondent_count,
    ROUND(AVG(bmi), 1)       AS avg_bmi,
    ROUND(AVG(age), 1)       AS avg_age
FROM health_survey
GROUP BY suburb
ORDER BY respondent_count DESC;


-- Query 7: Gender distribution across conditions
SELECT
    primary_condition,
    gender,
    COUNT(*) AS count
FROM health_survey
WHERE primary_condition != 'Not Recorded'
  AND gender IN ('Male', 'Female', 'Other')
GROUP BY primary_condition, gender
ORDER BY primary_condition, count DESC;


-- ──────────────────────────────────────────────────────────
-- SECTION 3: Cohort Analysis
-- ──────────────────────────────────────────────────────────

-- Query 8: Define and profile high-utilisation cohort
--   (>6 GP visits/year — a common threshold in PHN reporting)
SELECT
    CASE
        WHEN gp_visits_last_year > 6 THEN 'High Utilisation'
        ELSE 'Standard'
    END                                     AS cohort,
    COUNT(*)                                AS n,
    ROUND(AVG(age), 1)                      AS avg_age,
    ROUND(AVG(bmi), 1)                      AS avg_bmi,
    ROUND(AVG(satisfaction_score), 2)       AS avg_satisfaction,
    ROUND(AVG(gp_visits_last_year), 2)      AS avg_gp_visits
FROM health_survey
GROUP BY cohort;


-- Query 9: Condition breakdown within high-utilisation cohort
SELECT
    primary_condition,
    COUNT(*)                                         AS n,
    ROUND(COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (), 1)                    AS pct_of_cohort
FROM health_survey
WHERE gp_visits_last_year > 6
GROUP BY primary_condition
ORDER BY n DESC;


-- ──────────────────────────────────────────────────────────
-- SECTION 4: Trend Analysis & Window Functions
-- ──────────────────────────────────────────────────────────

-- Query 10: Age-band trend — satisfaction and access by age group
SELECT
    CASE
        WHEN age BETWEEN 18 AND 29 THEN '18-29'
        WHEN age BETWEEN 30 AND 44 THEN '30-44'
        WHEN age BETWEEN 45 AND 59 THEN '45-59'
        WHEN age BETWEEN 60 AND 74 THEN '60-74'
        ELSE '75+'
    END                                             AS age_group,
    COUNT(*)                                        AS n,
    ROUND(AVG(satisfaction_score), 2)               AS avg_satisfaction,
    ROUND(AVG(gp_visits_last_year), 2)              AS avg_gp_visits,
    ROUND(
        SUM(CASE WHEN has_regular_gp = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 1)                      AS pct_with_regular_gp
FROM health_survey
GROUP BY age_group
ORDER BY age_group;


-- Query 11: Suburb ranking by satisfaction score (window function)
SELECT
    suburb,
    ROUND(AVG(satisfaction_score), 2)           AS avg_satisfaction,
    COUNT(*)                                     AS n,
    RANK() OVER (
        ORDER BY AVG(satisfaction_score) DESC
    )                                            AS satisfaction_rank
FROM health_survey
GROUP BY suburb
ORDER BY satisfaction_rank;


-- Query 12: Cumulative GP visit distribution
--   (useful for identifying concentration of service utilisation)
SELECT
    gp_visits_last_year,
    COUNT(*)                                        AS respondents,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 1) AS pct_of_total,
    ROUND(SUM(COUNT(*)) OVER (
        ORDER BY gp_visits_last_year
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) * 100.0 / SUM(COUNT(*)) OVER (), 1)           AS cumulative_pct
FROM health_survey
GROUP BY gp_visits_last_year
ORDER BY gp_visits_last_year;

-- ============================================================
-- END OF PORTFOLIO
-- All queries tested against: western_sydney_health_survey_clean.csv
-- Version controlled in: github.com/ryo-arimura/data-portfolio
-- ============================================================
