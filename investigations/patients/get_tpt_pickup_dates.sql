```sql
/*
===============================================================================
Name:
    Get TPT Pickup Dates

Category:
    Patient Investigation

Purpose:
    Retrieves the active First TPT Pickup and Last TPT Pickup observations
    for a specific patient.

Use Case:
    Use this query to identify the obs_id and current pickup date before
    making a TPT pickup date correction.

Typical Workflow:

    Step 1:
        Run this query using the patient's person_id
        ↓
        Identify the First or Last TPT Pickup observation

    Step 2:
        Record the corresponding obs_id
        ↓
        Use the appropriate update query

Parameters:
    person_id

Concept IDs:
    164852 = First TPT Pickup
    166096 = Last TPT Pickup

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
        WHEN concept_id = 164852 THEN 'First TPT Pickup'
        WHEN concept_id = 166096 THEN 'Last TPT Pickup'
    END AS pickup_type,
    value_datetime AS pickup_date,
    voided
FROM openmrs.obs
WHERE person_id = 9182
  AND concept_id IN (164852, 166096)
  AND voided = 0
ORDER BY concept_id, value_datetime;
```
