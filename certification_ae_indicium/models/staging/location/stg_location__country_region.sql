{{ 
config(
    tags=['staging', 'location'],
    unique_key='country_region_id'
) 
}}

with 
    source as (
        select
            `Countryregion.Countryregioncode`::string as country_region_id
            , `Countryregion.Name` as country_name
        from {{ source('ae_indicium', 'country_region') }}
    )

select *
from source