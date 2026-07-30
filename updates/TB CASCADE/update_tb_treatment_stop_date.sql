/*
===============================================================================
Name:
    Update TB Treatment Stop Date

Category:
    Patient Data Update

Purpose:
    Updates the TB Treatment Stop Date for a specific patient.

Description:
    The TB Treatment Stop Date is stored in the obs table using:

        Concept ID: 159431
        Field:      obs_datetime

    The obs_id should first be obtained using:

        get_tb_treatment_dates.sql

Typical Workflow:
    Step 1:
        Run get_tb_treatment_dates.sql
        ↓
        Obtain the obs_id for the TB Treatment Stop Date

    Step 2:
        Confirm the current treatment date
        ↓
        Determine the correct treatment stop date

    Step 3:
        Update obs_datetime using the obs_id
        ↓
        Verify the updated record

Parameters:
    person_id
    obs_id
    new treatment stop date

Example:
    person_id = 9182
    obs_id = 123457
    new treatment stop date = 2026-11-15

Tables Used:
    obs

===============================================================================
*/


UPDATE openmrs.obs
SET obs_datetime = '2026-11-15 00:00:00'
WHERE obs_id = 123457
  AND person_id = 9182
  AND concept_id = 159431
  AND voided = 0;