{{ 
config(
    tags=['staging', 'location'],
    unique_key='state_province_id'
) 
}}

with 
    source as (
        select
            `Stateprovince.Stateorovinceid`::string as state_province_id
            , `Stateprovince.Name` as state_province_name
            , `Stateprovince.Countryregioncode`::string as country_region_id
        from {{ source('ae_indicium', 'state_province') }}
    )

select *
from source