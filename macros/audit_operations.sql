{% macro audit_insert(table_name,status) %}

     INSERT INTO audit_log(table_name,run_time,status)
     VALUES('{{ table_name }}',GETDATE(),'{{ status }}')

{% endmacro %} 

{# audit_insert with invocation_id #}
{% macro hotel_insert_invo_id(table_name, status) %}
   
     INSERT INTO hotel_audit(invocation_id,table_name,run_time,status) 
     VALUES ('{{ invocation_id }}','{{ table_name }}', GETDATE(),'{{ status }}')

{% endmacro%}     

