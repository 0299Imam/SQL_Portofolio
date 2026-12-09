-- 1. Data distribution

-- Distribution of thyroid function types by risk level
SELECT
    "Thyroid Function",
    Risk,
    COUNT(*) AS number_of_patients
FROM Thyroid_Diff
GROUP BY "Thyroid Function", Risk
ORDER BY number_of_patients DESC;

-- Patients with clinical hyperthyroidism
SELECT *
FROM Thyroid_Diff
WHERE "Thyroid Function" = 'Clinical Hyperthyroidism';

-- 2. Risk factors and recurrence

-- Patient counts by smoking history and risk level
SELECT Smoking, Risk, COUNT(*) AS number_of_patients
FROM Thyroid_Diff
GROUP BY Smoking, Risk
ORDER BY number_of_patients DESC;

-- Recurrence counts by smoking history
SELECT
    Smoking,
    COUNT(*) AS number_of_patients,
    SUM(CASE WHEN Recurred = 'Yes' THEN 1 ELSE 0 END) AS recurrence_count
FROM Thyroid_Diff
GROUP BY Smoking;

-- 3. Cohort exploration

-- Characteristics of patients with recurrence
SELECT Age, Gender, Smoking, "Thyroid Function", Risk, Response
FROM Thyroid_Diff
WHERE Recurred = 'Yes';

-- Characteristics of high-risk patients and their treatment response
SELECT
    Age,
    Gender,
    Smoking,
    "Thyroid Function",
    Risk,
    Pathology,
    Focality,
    Response
FROM Thyroid_Diff
WHERE Risk = 'High';

-- 4. Stage and risk analysis

-- Patient counts by clinical stage and risk level
SELECT Stage, Risk, COUNT(*) AS number_of_patients
FROM Thyroid_Diff
GROUP BY Stage, Risk;

-- Patient counts by physical examination finding and clinical stage
SELECT Physical_Examination, Stage, COUNT(*) AS number_of_patients
FROM Thyroid_Diff
GROUP BY Physical_Examination, Stage;

-- 5. Outcomes

-- Treatment responses among patients without recurrence
SELECT Response, COUNT(*) AS number_of_patients
FROM Thyroid_Diff
WHERE Recurred = 'No'
GROUP BY Response;

-- Patient counts by treatment response and pathology
SELECT Response, Pathology, COUNT(*) AS number_of_patients
FROM Thyroid_Diff
GROUP BY Response, Pathology
ORDER BY number_of_patients DESC;
