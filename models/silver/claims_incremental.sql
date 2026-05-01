{{ config(
    materialized='incremental',
    unique_key='id',
    incremental_strategy='merge'
) }}

select 
    id,
    claim_number,
    patient_id,
    hospital_code,
    incident_date,
    report_date,
    claim_type,
    status,
    amount,
    department,
    region,
    priority_level,
    assigned_to,
    last_updated,
    is_duplicate_flag
from {{ source('sql_server', 'CDCtest') }}
