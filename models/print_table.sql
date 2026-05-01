

{# query comment becouse pre ans podt add in the dbt-project.yml #}
{# {{ config(
    materialized='table',

    post_hook="
        INSERT INTO audit_log (table_name, run_time, status)
        VALUES ('print_table', GETDATE(), 'SUCCESS')
    "
) }} #}
select *
from {{ source('test', 'call') }}



