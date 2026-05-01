{% macro audit_insert(table_name,status) %}

     INSERT INTO audit_log(table_name,run_time,status)
     VALUES('{{ table_name }}',GETDATE(),'{{ status }}')

{% endmacro %}     