-- models/test_utils.sql
	--
SELECT 
    incidentID,
    {{var('surrogate_key_col')}},-- variable declare in profile.yml file 
    {{ dbt_utils.generate_surrogate_key(['incidentID','dateKey']) }} AS sk
from {{ source('test', 'call') }}
