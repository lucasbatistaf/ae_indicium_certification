{{ 
config(
    tags=['staging', 'order_detail'],
    unique_key='order_id'
) 
}}

with 
    source as (
        select
            `Creditcard.Creditcardid`::string as credit_card_id
            , coalesce(`Creditcard.Cardtype`, 'No Credit Card') as credit_card_type
        from {{ source('ae_indicium', 'credit_card') }}
    )

select *
from source