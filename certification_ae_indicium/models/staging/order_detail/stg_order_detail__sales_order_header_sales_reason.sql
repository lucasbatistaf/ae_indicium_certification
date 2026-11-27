{{ 
config(
    tags=['staging', 'order_detail'],
    unique_key='order_id'
) 
}}

with 
    source as (
        select
            `Salesorderheadersalesreason.Salesorderid`::string as order_id
	        , `Salesorderheadersalesreason.Salesreasonid`::string as reason_id
        from {{ source('ae_indicium', 'sales_order_header_sales_reason') }}
    )

select
    order_id
    , listagg(reason_id, '')::integer as reason_id
from source
group by 1