{{ 
config(
    tags=['staging', 'location'],
    unique_key='location_id'
) 
}}

with 
    source as (
        select
            `Address.Addressid`::string as location_id
            , `Address.City` as city_name
            , `Address.Stateprovinceid`::string as state_province_id
        from {{ source('ae_indicium', 'address') }}
    )

select *
from source