{{ 
config(
    tags=['staging', 'customer'],
    unique_key='person_id'
) 
}}

with 
    source as (
        select
            `Person.Businessentityid`::string as person_id
            , `Person.Persontype` as person_type
            , COALESCE(`Person.Firstname` || ' ' || `Person.Lastname`, 'No name') as person_name
        from {{ source('ae_indicium', 'person') }}
        where `Person.Persontype` IN ('IN', 'SC')
    )

select *
from source
