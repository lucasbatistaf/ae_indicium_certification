{{ 
config(
    tags=['staging', 'customer'],
    unique_key='customer_id'
) 
}}

with 
    source as (
        select
            `Customer.Customerid`::string as customer_id
            , `Customer.Personid`::string as person_id
            , `Customer.Storeid`::string as store_id
        from {{ source('ae_indicium', 'customer') }}
    )

select *
from source