{{ config(
    materialized='table',
    unique_key='id'
) }}

select *
from {{ source('sql_server', 'CDCtest') }}

{% if is_incremental() %}
where last_updated >= (
    select dateadd(day, -1, max(last_updated))
    from {{ this }}
)
{% endif %}