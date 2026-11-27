{{ 
config(
    tags=['staging', 'customer'],
    unique_key='store_id'
) 
}}

with 
    source as (
        select
            `Store.Businessentityid`::string as store_id
            , `Store.Name` as store_name
        from {{ source('ae_indicium', 'store') }}
    )

select *
from source