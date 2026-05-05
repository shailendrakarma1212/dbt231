{{ config(
    post_hook= hotel_insert_invo_id(this, 'SUCCESS')
) }}
select * from {{ ref('hotel_audit') }}
