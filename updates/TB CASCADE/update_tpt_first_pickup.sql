```sql
/*
===============================================================================
Name:
    Update First TPT Pickup Date

Category:
    Patient Data Update

Purpose:
    Updates the First TPT Pickup date for a specific patient.

Description:
    The First TPT Pickup is stored in the obs table using:

        Concept ID: 164852
        Field:      value_datetime

    The obs_id should first be obtained using the corresponding query
    in the fetch folder.

Typical Workflow:

    Step 1:
        Run get_tpt_pickup_dates.sql
        ↓
        Obtain the obs_id for the First TPT Pickup

    Step 2:
        Confirm the current pickup date
        ↓
        Determine the correct pickup date

    Step 3:
        Update value_datetime using the obs_id
        ↓
        Verify the updated record

Parameters:
    person_id
    obs_id
    new pickup date

Example:
    person_id = 9182
    obs_id = 9828883
    new pickup date = 2026-05-15 00:00:00

Tables Used:
    obs

===============================================================================
*/


UPDATE openmrs.obs
SET value_datetime = '2026-05-15 00:00:00'
WHERE obs_id = 9828883
  AND person_id = 9182
  AND concept_id = 164852
  AND voided = 0;
```
