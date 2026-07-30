```sql
/*
===============================================================================
Name:
    Update Last TPT Pickup Date

Category:
    Patient Data Update

Purpose:
    Updates the Last TPT Pickup date for a specific patient.

Description:
    The Last TPT Pickup is stored in the obs table using:

        Concept ID: 166096
        Field:      value_datetime

    The obs_id should first be obtained using the corresponding query
    in the fetch folder.

Typical Workflow:

    Step 1:
        Run get_tpt_pickup_dates.sql
        ↓
        Obtain the obs_id for the Last TPT Pickup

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
    obs_id = 9828884
    new pickup date = 2026-07-25 00:00:00

Tables Used:
    obs

===============================================================================
*/


UPDATE openmrs.obs
SET value_datetime = '2026-07-25 00:00:00'
WHERE obs_id = 9828884
  AND person_id = 9182
  AND concept_id = 166096
  AND voided = 0;
```
