with source as (
        select * from {{ source('test1', 'CDCtest') }}
  ),
  renamed as (
      select *
          

      from source
  )
  select *
  from renamed
    



       