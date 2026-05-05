{{ config(materialized='ephemeral') }}
select IncidentID,cadref
from {{ source('test', 'call') }}




