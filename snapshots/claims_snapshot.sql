{% snapshot claims_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='id',
        strategy='timestamp',
        updated_at='last_updated'
    )
}}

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
from {{ ref('claims_incremental') }}
{% if is_incremental() %}
where last_updated >= (
    select dateadd(day, -1, max(last_updated))
    from {{ this }}
)
{% endif %}

{% endsnapshot %}