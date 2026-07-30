/*
===============================================================================
Name:
    Get TB Treatment Dates

Category:
    Patient Investigation

Purpose:
    Retrieves the active TB Treatment Start Date and TB Treatment Stop Date
    observations for a specific patient.

Use Case:
    Use this query to identify the observation ID and current treatment date
    before making a TB treatment date correction.

Typical Workflow:
    Step 1:
        Run this query using the patient's person_id
        ↓
        Identify the TB Treatment Start or Stop observation

    Step 2:
        Record the obs_id
        ↓
        Use the appropriate update query

Parameters:
    person_id

Concept IDs:
    1113   = TB Treatment Start Date
    159431 = TB Treatment Stop Date

Date Field:
    obs_datetime

Date Format:
    YYYY-MM-DD HH:MM:SS

Example:
    person_id = 9182

Tables Used:
    obs

===============================================================================
*/

SELECT
    obs_id,
    person_id,
    concept_id,
    CASE
        WHEN concept_id = 1113 THEN 'TB Treatment Start Date'
        WHEN concept_id = 159431 THEN 'TB Treatment Stop Date'
    END AS treatment_date_type,
    obs_datetime AS treatment_date
FROM openmrs.obs
WHERE person_id = 9182
  AND concept_id IN (1113, 159431)
  AND voided = 0
ORDER BY concept_id, obs_datetime;