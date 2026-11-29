/*
===============================================================================
Name:
    Void TPT Pickup Observation(s)

Category:
    Patient Data Void (Soft Delete)

Purpose:
    Marks First TPT Pickup (164852) and/or Last TPT Pickup (166096)
    observations as voided for a specific patient while preserving audit history.

Parameters:
    person_id
    obs_id (optional filter when voiding one specific row)
    concept_id (164852 = First TPT Pickup, 166096 = Last TPT Pickup)
    voided_by (users.user_id)
    void_reason

Example:
    person_id = 2885
    concept_id IN (164852, 166096)
    voided_by = 1
    void_reason = 'Data entry error on TPT pickup record'

Tables Used:
    obs

===============================================================================
*/

UPDATE openmrs.obs
SET voided = 1,
    voided_by = 1,
    date_voided = NOW(),
    void_reason = 'Data entry error on TPT pickup record'
WHERE person_id = 2885
  AND concept_id IN (164852, 166096)
  AND voided = 0;
  -- To target a single row from your SELECT output, uncomment and set obs_id:
  -- AND obs_id = 123456;



  /*
===============================================================================
Name:
    Physical Delete TPT Pickup Observation(s)

Category:
    Patient Data Deletion (Permanent)

Purpose:
    Permanently removes First TPT Pickup (164852) and/or Last TPT Pickup
    (166096) rows from openmrs.obs for a specific patient.

Parameters:
    person_id
    obs_id (optional filter when deleting one specific row)
    concept_id (164852 = First TPT Pickup, 166096 = Last TPT Pickup)

Example:
    person_id = 2885
    concept_id IN (164852, 166096)

Tables Used:
    obs

===============================================================================
*/

DELETE FROM openmrs.obs
WHERE person_id = 2885
  AND concept_id IN (164852, 166096);
  -- To target a single row from your SELECT output, uncomment and set obs_id:
  -- AND obs_id = 123456;



--POST DELETE VERIFICATION
-- Run the following query to confirm that the TPT Pickup observations have been deleted:
SELECT
    obs_id,
    person_id,
    concept_id,
    CASE
        WHEN concept_id = 164852 THEN 'First TPT Pickup'
        WHEN concept_id = 166096 THEN 'Last TPT Pickup'
    END AS pickup_type,
    value_datetime AS pickup_date,
    voided,
    voided_by,
    date_voided,
    void_reason
FROM openmrs.obs
WHERE person_id IN (2885, 2887, 2892)
  AND concept_id IN (164852, 166096)
ORDER BY person_id, concept_id, value_datetime;